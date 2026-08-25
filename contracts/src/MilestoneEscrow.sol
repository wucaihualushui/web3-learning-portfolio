// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import { ReentrancyGuard } from "@openzeppelin/contracts/utils/ReentrancyGuard.sol";

/// @title MilestoneEscrow
/// @notice Holds native tokens for milestones approved by a client and claimed by a contractor.
/// @dev A learning project only. It has no dispute resolver, upgrade path, or independent audit.
contract MilestoneEscrow is ReentrancyGuard {
    uint256 public constant MAX_MILESTONES = 50;

    enum Status {
        Pending,
        Approved,
        Released,
        Refunded
    }

    struct Milestone {
        uint256 amount;
        Status status;
    }

    error ZeroAddress();
    error SameParticipant();
    error InvalidDuration();
    error InvalidMilestoneCount();
    error ZeroMilestoneAmount(uint256 milestoneId);
    error IncorrectFunding(uint256 expected, uint256 actual);
    error Unauthorized();
    error InvalidMilestone(uint256 milestoneId);
    error InvalidStatus(uint256 milestoneId, Status expected, Status actual);
    error ApprovalPeriodEnded();
    error DeadlineNotReached();
    error TransferFailed();
    error DirectFundingDisabled();

    event EscrowCreated(
        address indexed client,
        address indexed contractor,
        uint256 deadline,
        uint256 totalFunded,
        uint256 milestoneCount
    );
    event MilestoneApproved(uint256 indexed milestoneId, uint256 amount);
    event MilestoneReleased(uint256 indexed milestoneId, uint256 amount);
    event MilestoneRefunded(uint256 indexed milestoneId, uint256 amount);

    address public immutable client;
    address payable public immutable contractor;
    uint256 public immutable deadline;
    uint256 public immutable totalFunded;

    Milestone[] private milestones;

    constructor(address payable contractor_, uint256 duration, uint256[] memory milestoneAmounts)
        payable {
        if (contractor_ == address(0)) revert ZeroAddress();
        if (contractor_ == msg.sender) revert SameParticipant();
        if (duration == 0) revert InvalidDuration();
        if (milestoneAmounts.length == 0 || milestoneAmounts.length > MAX_MILESTONES) {
            revert InvalidMilestoneCount();
        }

        uint256 expectedFunding;
        for (uint256 index; index < milestoneAmounts.length; ++index) {
            uint256 amount = milestoneAmounts[index];
            if (amount == 0) revert ZeroMilestoneAmount(index);
            expectedFunding += amount;
            milestones.push(Milestone({ amount: amount, status: Status.Pending }));
        }
        if (msg.value != expectedFunding) revert IncorrectFunding(expectedFunding, msg.value);

        client = msg.sender;
        contractor = contractor_;
        deadline = block.timestamp + duration;
        totalFunded = expectedFunding;

        emit EscrowCreated(
            msg.sender, contractor_, deadline, expectedFunding, milestoneAmounts.length
        );
    }

    receive() external payable {
        revert DirectFundingDisabled();
    }

    function approveMilestone(uint256 milestoneId) external {
        if (msg.sender != client) revert Unauthorized();
        if (block.timestamp >= deadline) revert ApprovalPeriodEnded();

        Milestone storage milestone = _milestone(milestoneId);
        _requireStatus(milestoneId, milestone, Status.Pending);
        milestone.status = Status.Approved;

        emit MilestoneApproved(milestoneId, milestone.amount);
    }

    function claimMilestone(uint256 milestoneId) external nonReentrant {
        if (msg.sender != contractor) revert Unauthorized();

        Milestone storage milestone = _milestone(milestoneId);
        _requireStatus(milestoneId, milestone, Status.Approved);
        uint256 amount = milestone.amount;
        milestone.status = Status.Released;

        (bool success,) = contractor.call{ value: amount }("");
        if (!success) revert TransferFailed();

        emit MilestoneReleased(milestoneId, amount);
    }

    function refundMilestone(uint256 milestoneId) external nonReentrant {
        if (msg.sender != client) revert Unauthorized();
        if (block.timestamp < deadline) revert DeadlineNotReached();

        Milestone storage milestone = _milestone(milestoneId);
        _requireStatus(milestoneId, milestone, Status.Pending);
        uint256 amount = milestone.amount;
        milestone.status = Status.Refunded;

        (bool success,) = payable(client).call{ value: amount }("");
        if (!success) revert TransferFailed();

        emit MilestoneRefunded(milestoneId, amount);
    }

    function milestoneCount() external view returns (uint256) {
        return milestones.length;
    }

    function getMilestone(uint256 milestoneId) external view returns (Milestone memory) {
        return _milestone(milestoneId);
    }

    function _milestone(uint256 milestoneId) private view returns (Milestone storage milestone) {
        if (milestoneId >= milestones.length) revert InvalidMilestone(milestoneId);
        return milestones[milestoneId];
    }

    function _requireStatus(uint256 milestoneId, Milestone storage milestone, Status expected)
        private
        view
    {
        if (milestone.status != expected) {
            revert InvalidStatus(milestoneId, expected, milestone.status);
        }
    }
}
