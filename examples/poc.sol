// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// Local PoC template for Foundry/Hardhat tests.
contract Poc {
    function check(string calldata v) external pure returns (bool) {
        return keccak256(bytes(v)) == keccak256(bytes("expected"));
    }
}
