// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import {MyToken} from "../src/Counter.sol";

contract CounterTest is Test {
   MyToken public token;
   uint256 coin=1 ether;
    function setUp() public {
       token= new MyToken(0x0424924d148d3e95BEDaE456c20a000728095098,"rohit","rs",coin);
    }




//     function testowner() public{

//       address test=0x0424924d148d3e95BEDaE456c20a000728095098;

//      assertEq(address(token),test);

        
//     }

//     function testmint() public{


// uint256 test= 1 ether;

// assertEq(token.balanceOf(token.intial_owner()), test);

//     }

  
}
