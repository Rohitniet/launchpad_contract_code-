// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import {factory} from "../src/factory.sol";
import "../src/Counter.sol";

contract CounterTest is Test {
   factory public fact;
   
    function setUp() public {

        fact =new factory();
       
    }

    function testcoin() public{
        uint256 amount= 1 ether;

        address token=fact.createtoken(0x0424924d148d3e95BEDaE456c20a000728095098, "rohit", "rs", amount);

        MyToken tok= MyToken(token);


        assertEq(tok.intial_owner(),0x0424924d148d3e95BEDaE456c20a000728095098 );
        assertEq(tok.name(), "rohit");
        assertEq(tok.symbol(), "rs");
    }





  
}
