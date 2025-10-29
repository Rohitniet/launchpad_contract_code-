// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;
import  "node_modules/@openzeppelin/contracts/token/ERC20/ERC20.sol";

import "node_modules/@openzeppelin/contracts/access/Ownable.sol";

contract MyToken is ERC20 ,Ownable{

    address public intial_owner;


    constructor( address intialad, string memory name,string memory symbol,uint intialmint) ERC20(name,symbol) Ownable(intialad) {

        
        intial_owner=intialad;
        _transferOwnership(intial_owner);

        _mint(intialad,intialmint);

    }
 

   
}
