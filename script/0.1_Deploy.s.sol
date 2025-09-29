// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.22;

import "forge-std/Script.sol";
import {MyOFT} from "../src/MyOFT.sol";

contract DeployOFT is Script {
    function run() external {
        // Replace these env vars with your own values
        address endpoint = vm.envAddress("ENDPOINT_ADDRESS");
        address owner = vm.envAddress("OWNER_ADDRESS");

        vm.startBroadcast(vm.envUint("PRIVATE_KEY_OWNER"));
        MyOFT myOFT = new MyOFT("Centralized OFT", "COFT", endpoint, owner);

        if (block.chainid == 11155111) {
            // only runs on Sepolia
            console.log("Running on Sepolia");
            // mint tokens to owner
            myOFT.mint(owner, 1000e18);
        } else {
            console.log("Not Sepolia, skipping...");
        }

        vm.stopBroadcast();

        console.log("MyOFT deployed to:", address(myOFT));
    }
}
