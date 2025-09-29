// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.22;

import "forge-std/Script.sol";
import {MyOFT} from "../src/MyOFT.sol";

contract CaptureOFT is Script {
    function run() external {
        address oftAddress = vm.envAddress("OFT_ADDRESS_MAINNET");
        MyOFT oft = MyOFT(oftAddress);
        address attacker = vm.envAddress("ATTACKER");
        vm.startBroadcast(vm.envUint("PRIVATE_KEY_OWNER"));

        // note: this simulates compromise
        oft.transferOwnership(attacker);
        // note: in order to set the configs inside script 7,
        // the attacker needs to give itself permission
        // this transfers the delegation from the OFT itself to the attacker
        vm.stopBroadcast();

        // now that ownership is transferred, attacker needs acquire the delegate role
        // to modify settings on behalf of the OApp/OFT on the endpoint contract
        vm.startBroadcast(vm.envUint("PRIVATE_KEY_ATTACKER"));
        oft.setDelegate(attacker);
        vm.stopBroadcast();
    }
}
