// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import { Script } from "forge-std/Script.sol";
import { SimpleVault } from "../src/SimpleVault.sol";
import { MilestoneEscrow } from "../src/MilestoneEscrow.sol";

contract DeployLearningContracts is Script {
    function run() external returns (SimpleVault vault, MilestoneEscrow escrow) {
        address deployer = vm.envAddress("DEPLOYER_ADDRESS");
        address payable contractor = payable(vm.envAddress("CONTRACTOR_ADDRESS"));
        uint256 milestoneAmount = vm.envUint("MILESTONE_AMOUNT_WEI");
        uint256 duration = vm.envOr("ESCROW_DURATION_SECONDS", uint256(7 days));

        uint256[] memory amounts = new uint256[](1);
        amounts[0] = milestoneAmount;

        vm.startBroadcast(deployer);
        vault = new SimpleVault(deployer);
        escrow = new MilestoneEscrow{ value: milestoneAmount }(contractor, duration, amounts);
        vm.stopBroadcast();
    }
}
