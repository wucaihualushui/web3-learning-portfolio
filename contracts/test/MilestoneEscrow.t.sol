// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import { Test } from "forge-std/Test.sol";
import { MilestoneEscrow } from "../src/MilestoneEscrow.sol";

contract ReentrantContractor {
    MilestoneEscrow private escrow;
    uint256 private milestoneId;

    bool public reentrySucceeded;
    uint256 public reentryAttempts;

    function setEscrow(MilestoneEscrow escrow_) external {
        escrow = escrow_;
    }

    function claim(uint256 milestoneId_) external {
        milestoneId = milestoneId_;
        escrow.claimMilestone(milestoneId_);
    }

    receive() external payable {
        if (reentryAttempts == 0) {
            reentryAttempts = 1;
            (reentrySucceeded,) =
                address(escrow).call(abi.encodeCall(MilestoneEscrow.claimMilestone, (milestoneId)));
        }
    }
}

contract MilestoneEscrowTest is Test {
    MilestoneEscrow private escrow;
    address private client = makeAddr("client");
    address payable private contractor = payable(makeAddr("contractor"));
    address private stranger = makeAddr("stranger");
    uint256 private constant DURATION = 7 days;

    function setUp() external {
        vm.deal(client, 10 ether);
        escrow = _deployTwoMilestones(contractor);
    }

    function test_ConstructorCreatesFundedPendingMilestones() external view {
        assertEq(escrow.client(), client);
        assertEq(escrow.contractor(), contractor);
        assertEq(escrow.totalFunded(), 3 ether);
        assertEq(escrow.milestoneCount(), 2);
        assertEq(address(escrow).balance, 3 ether);

        MilestoneEscrow.Milestone memory first = escrow.getMilestone(0);
        assertEq(first.amount, 1 ether);
        assertEq(uint256(first.status), uint256(MilestoneEscrow.Status.Pending));
    }

    function test_ConstructorCreatesThreeFundedPendingMilestones() external {
        uint256[] memory amounts = new uint256[](3);
        amounts[0] = 1 ether;
        amounts[1] = 2 ether;
        amounts[2] = 3 ether;

        vm.prank(client);
        MilestoneEscrow threeMilestoneEscrow =
            new MilestoneEscrow{ value: 6 ether }(contractor, DURATION, amounts);

        assertEq(threeMilestoneEscrow.milestoneCount(), 3);
        assertEq(threeMilestoneEscrow.totalFunded(), 6 ether);
        assertEq(address(threeMilestoneEscrow).balance, 6 ether);

        MilestoneEscrow.Milestone memory first = threeMilestoneEscrow.getMilestone(0);
        MilestoneEscrow.Milestone memory second = threeMilestoneEscrow.getMilestone(1);
        MilestoneEscrow.Milestone memory third = threeMilestoneEscrow.getMilestone(2);

        assertEq(first.amount, 1 ether);
        assertEq(second.amount, 2 ether);
        assertEq(third.amount, 3 ether);
        assertEq(uint256(first.status), uint256(MilestoneEscrow.Status.Pending));
        assertEq(uint256(second.status), uint256(MilestoneEscrow.Status.Pending));
        assertEq(uint256(third.status), uint256(MilestoneEscrow.Status.Pending));
    }

    function test_ClientApprovesAndContractorClaims() external {
        vm.prank(client);
        escrow.approveMilestone(0);

        vm.prank(contractor);
        escrow.claimMilestone(0);

        MilestoneEscrow.Milestone memory milestone = escrow.getMilestone(0);
        assertEq(uint256(milestone.status), uint256(MilestoneEscrow.Status.Released));
        assertEq(contractor.balance, 1 ether);
        assertEq(address(escrow).balance, 2 ether);
    }

    function test_StrangerCannotApproveClaimOrRefund() external {
        vm.expectRevert(MilestoneEscrow.Unauthorized.selector);
        vm.prank(stranger);
        escrow.approveMilestone(0);

        vm.expectRevert(MilestoneEscrow.Unauthorized.selector);
        vm.prank(stranger);
        escrow.claimMilestone(0);

        vm.warp(escrow.deadline());
        vm.expectRevert(MilestoneEscrow.Unauthorized.selector);
        vm.prank(stranger);
        escrow.refundMilestone(0);
    }

    function test_CannotClaimTwice() external {
        vm.prank(client);
        escrow.approveMilestone(0);
        vm.prank(contractor);
        escrow.claimMilestone(0);

        vm.expectRevert();
        vm.prank(contractor);
        escrow.claimMilestone(0);
    }

    function test_ClientRefundsPendingMilestoneAtDeadline() external {
        uint256 clientBalanceBefore = client.balance;
        vm.warp(escrow.deadline());

        vm.prank(client);
        escrow.refundMilestone(0);

        MilestoneEscrow.Milestone memory milestone = escrow.getMilestone(0);
        assertEq(uint256(milestone.status), uint256(MilestoneEscrow.Status.Refunded));
        assertEq(client.balance, clientBalanceBefore + 1 ether);
    }

    function test_CannotRefundBeforeDeadline() external {
        vm.expectRevert(MilestoneEscrow.DeadlineNotReached.selector);
        vm.prank(client);
        escrow.refundMilestone(0);
    }

    function test_ApprovedMilestoneCanBeClaimedAfterDeadline() external {
        vm.prank(client);
        escrow.approveMilestone(0);
        vm.warp(escrow.deadline());

        vm.expectRevert();
        vm.prank(client);
        escrow.refundMilestone(0);

        vm.prank(contractor);
        escrow.claimMilestone(0);
        assertEq(contractor.balance, 1 ether);
    }

    function test_CannotApproveAfterDeadline() external {
        vm.warp(escrow.deadline());
        vm.expectRevert(MilestoneEscrow.ApprovalPeriodEnded.selector);
        vm.prank(client);
        escrow.approveMilestone(0);
    }

    function test_ClientCanApproveOneSecondBeforeDeadline() external {
        vm.warp(escrow.deadline() - 1);

        vm.prank(client);
        escrow.approveMilestone(0);

        MilestoneEscrow.Milestone memory milestone = escrow.getMilestone(0);
        assertEq(uint256(milestone.status), uint256(MilestoneEscrow.Status.Approved));
    }

    function test_ReentrancyCannotClaimMilestoneTwice() external {
        ReentrantContractor attacker = new ReentrantContractor();
        uint256[] memory amounts = new uint256[](1);
        amounts[0] = 1 ether;

        vm.prank(client);
        MilestoneEscrow target =
            new MilestoneEscrow{ value: 1 ether }(payable(address(attacker)), DURATION, amounts);
        attacker.setEscrow(target);

        vm.prank(client);
        target.approveMilestone(0);
        attacker.claim(0);

        assertEq(address(attacker).balance, 1 ether);
        assertEq(address(target).balance, 0);
        assertEq(attacker.reentryAttempts(), 1);
        assertFalse(attacker.reentrySucceeded());
    }

    function test_RejectsIncorrectFunding() external {
        uint256[] memory amounts = new uint256[](1);
        amounts[0] = 1 ether;

        vm.expectRevert(
            abi.encodeWithSelector(MilestoneEscrow.IncorrectFunding.selector, 1 ether, 0.5 ether)
        );
        vm.prank(client);
        new MilestoneEscrow{ value: 0.5 ether }(contractor, DURATION, amounts);
    }

    function test_RejectsDirectFunding() external {
        vm.deal(stranger, 1 ether);
        vm.expectRevert(MilestoneEscrow.DirectFundingDisabled.selector);
        vm.prank(stranger);
        (bool success,) = address(escrow).call{ value: 1 ether }("");
        success;
    }

    function _deployTwoMilestones(address payable contractor_)
        private
        returns (MilestoneEscrow deployed)
    {
        uint256[] memory amounts = new uint256[](2);
        amounts[0] = 1 ether;
        amounts[1] = 2 ether;

        vm.prank(client);
        deployed = new MilestoneEscrow{ value: 3 ether }(contractor_, DURATION, amounts);
    }
}
