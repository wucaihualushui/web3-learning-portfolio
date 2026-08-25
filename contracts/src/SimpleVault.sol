// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import { Ownable } from "@openzeppelin/contracts/access/Ownable.sol";
import { Pausable } from "@openzeppelin/contracts/utils/Pausable.sol";
import { ReentrancyGuard } from "@openzeppelin/contracts/utils/ReentrancyGuard.sol";

/// @title SimpleVault
/// @notice A deliberately small learning contract for native-token deposits and owner withdrawals.
/// @dev This contract is centralized, unaudited, and must not custody real user funds.
contract SimpleVault is Ownable, Pausable, ReentrancyGuard {
    error ZeroAmount();
    error ZeroAddress();
    error InsufficientBalance(uint256 available, uint256 requested);
    error TransferFailed();

    event Deposited(address indexed sender, uint256 amount);
    event Withdrawn(address indexed recipient, uint256 amount);

    mapping(address depositor => uint256 amount) public depositsByAddress;
    uint256 public totalDeposited;

    constructor(address initialOwner) Ownable(initialOwner) { }

    receive() external payable whenNotPaused {
        _recordDeposit();
    }

    function deposit() external payable whenNotPaused {
        _recordDeposit();
    }

    function currentBalance() external view returns (uint256) {
        return address(this).balance;
    }

    function withdraw(address payable recipient, uint256 amount) external onlyOwner nonReentrant {
        if (recipient == address(0)) revert ZeroAddress();
        if (amount == 0) revert ZeroAmount();

        uint256 available = address(this).balance;
        if (amount > available) revert InsufficientBalance(available, amount);

        (bool success,) = recipient.call{ value: amount }("");
        if (!success) revert TransferFailed();

        emit Withdrawn(recipient, amount);
    }

    function pause() external onlyOwner {
        _pause();
    }

    function unpause() external onlyOwner {
        _unpause();
    }

    function _recordDeposit() private {
        if (msg.value == 0) revert ZeroAmount();
        depositsByAddress[msg.sender] += msg.value;
        totalDeposited += msg.value;
        emit Deposited(msg.sender, msg.value);
    }
}
