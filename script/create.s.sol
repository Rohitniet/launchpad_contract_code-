// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/factory.sol";

contract CreateToken is Script {
    function run() public {
        vm.startBroadcast();

        address initialOwner = msg.sender;
        uint256 initialSupply = 1000;
        string memory name = "venome";
        string memory symbol = "vn";

       factory fact= new factory();

        address tokenAddress = fact.createtoken(initialOwner,  name, symbol,initialSupply);
        console.log("Token created at address:", tokenAddress );

        vm.stopBroadcast();
 }
}