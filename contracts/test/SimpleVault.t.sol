// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import { Test } from "forge-std/Test.sol";
import { Ownable } from "@openzeppelin/contracts/access/Ownable.sol";
import { Pausable } from "@openzeppelin/contracts/utils/Pausable.sol";
import { SimpleVault } from "../src/SimpleVault.sol";

contract SimpleVaultTest is Test {
    SimpleVault private vault;
    address private owner = makeAddr("owner");
    address private alice = makeAddr("alice");
    address payable private recipient = payable(makeAddr("recipient"));

    function setUp() external {
        vault = new SimpleVault(owner);
        vm.deal(alice, 10 ether);
    }

    function test_DepositTracksSenderAndBalance() external {
        vm.prank(alice);
        vault.deposit{ value: 1 ether }();

        assertEq(address(vault).balance, 1 ether);
        assertEq(vault.depositsByAddress(alice), 1 ether);
        assertEq(vault.totalDeposited(), 1 ether);
    }

    function testFuzz_ReceiveTracksDirectTransfer(uint96 rawAmount) external {
        uint256 amount = bound(uint256(rawAmount), 1, 10 ether);
        vm.deal(alice, amount);

        vm.prank(alice);
        (bool success,) = address(vault).call{ value: amount }("");

        assertTrue(success);
        assertEq(vault.depositsByAddress(alice), amount);
        assertEq(address(vault).balance, amount);
    }

    function test_OwnerCanWithdraw() external {
        vm.prank(alice);
        vault.deposit{ value: 1 ether }();

        vm.prank(owner);
        vault.withdraw(recipient, 0.4 ether);

        assertEq(recipient.balance, 0.4 ether);
        assertEq(address(vault).balance, 0.6 ether);
        assertEq(vault.totalDeposited(), 1 ether);
    }

    function test_NonOwnerCannotWithdraw() external {
        vm.prank(alice);
        vault.deposit{ value: 1 ether }();

        vm.expectRevert(abi.encodeWithSelector(Ownable.OwnableUnauthorizedAccount.selector, alice));
        vm.prank(alice);
        vault.withdraw(recipient, 1 ether);

        assertEq(address(vault).balance, 1 ether);
        assertEq(recipient.balance, 0);
    }

    function test_CannotWithdrawMoreThanBalance() external {
        vm.prank(alice);
        vault.deposit{ value: 1 ether }();

        vm.expectRevert(
            abi.encodeWithSelector(SimpleVault.InsufficientBalance.selector, 1 ether, 2 ether)
        );
        vm.prank(owner);
        vault.withdraw(recipient, 2 ether);
    }

    function test_PauseStopsNewDepositsButNotOwnerWithdrawals() external {
        vm.prank(alice);
        vault.deposit{ value: 1 ether }();

        vm.prank(owner);
        vault.pause();

        vm.expectRevert(Pausable.EnforcedPause.selector);
        vm.prank(alice);
        vault.deposit{ value: 1 ether }();

        assertEq(address(vault).balance, 1 ether);
        assertEq(vault.depositsByAddress(alice), 1 ether);

        vm.prank(owner);
        vault.withdraw(recipient, 1 ether);
        assertEq(recipient.balance, 1 ether);
    }

    function test_RejectsZeroValueDeposit() external {
        vm.expectRevert(SimpleVault.ZeroAmount.selector);
        vm.prank(alice);
        vault.deposit();
    }

    function test_RejectsZeroAddressWithdrawal() external {
        vm.prank(alice);
        vault.deposit{ value: 1 ether }();

        vm.expectRevert(SimpleVault.ZeroAddress.selector);
        vm.prank(owner);
        vault.withdraw(payable(address(0)), 1 ether);
    }

    function testFuzz_DepositTracksAnyPositiveAmount(uint96 rawAmount) external {
        uint256 amount = bound(uint256(rawAmount), 1, 10 ether);
        vm.deal(alice, amount);

        vm.prank(alice);
        vault.deposit{ value: amount }();

        assertEq(vault.depositsByAddress(alice), amount);
        assertEq(address(vault).balance, amount);
    }

    function test_CurrentBalanceMatchesContractBalance() external {
        vm.prank(alice);
        vault.deposit{ value: 1 ether }();

        vm.prank(owner);
        vault.withdraw(recipient, 0.4 ether);

        assertEq(vault.currentBalance(), 0.6 ether);
    }

    function test_NonOwnerCannotPause() external {
        vm.expectRevert(abi.encodeWithSelector(Ownable.OwnableUnauthorizedAccount.selector, alice));

        vm.prank(alice);
        vault.pause();

        assertFalse(vault.paused());
    }

    function test_NonOwnerCannotUnpause() external {
        vm.prank(owner);
        vault.pause();

        vm.expectRevert(abi.encodeWithSelector(Ownable.OwnableUnauthorizedAccount.selector, alice));
        vm.prank(alice);
        vault.unpause();

        assertTrue(vault.paused());
    }
}
