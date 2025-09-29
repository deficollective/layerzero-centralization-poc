// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.22;

import "forge-std/Script.sol";
import {MyOFT} from "../src/MyOFT.sol";

/// @title LayerZero OApp Peer Configuration Script
/// @notice Sets up peer connections between OApp deployments on different chains
contract SetPeers is Script {
    function run() external {
        // Load environment variables
        address oapp = vm.envAddress("OFT_ADDRESS_ARBITRUM"); // Your OApp contract address

        // Example: Set peers for different chains
        // Format: (chain EID, peer address in bytes32)
        (uint32 eid1, bytes32 peer1) =
            (uint32(vm.envUint("CHAIN1_EID")), bytes32(uint256(uint160(vm.envAddress("OFT_ADDRESS_MAINNET")))));

        vm.startBroadcast(vm.envUint("PRIVATE_KEY_OWNER"));

        // Set peers for each chain
        MyOFT(oapp).setPeer(eid1, peer1);

        vm.stopBroadcast();
    }
}
