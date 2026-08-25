// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import { Test } from "forge-std/Test.sol";

contract GasTarget {
    function add(uint256 a, uint256 b) external pure returns (uint256) {
        return a + b;
    }
}

contract GasForwarder {
    GasTarget private immutable target;

    constructor(GasTarget target_) {
        target = target_;
    }

    function forwardAdd() external view returns (uint256) {
        return target.add{ gas: 50_000 }(1, 1);
    }
}

contract ExpectCallMinGasPracticeTest is Test {
    GasTarget private target;
    GasForwarder private forwarder;

    function setUp() external {
        target = new GasTarget();
        forwarder = new GasForwarder(target);
    }

    function test_ForwarderProvidesAtLeastMinimumGas() external {
        vm.expectCallMinGas(
            address(target), 0, 25_000, abi.encodeWithSelector(GasTarget.add.selector, 1, 1)
        );

        uint256 result = forwarder.forwardAdd();

        assertEq(result, 2);
    }
}
