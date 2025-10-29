// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;
import "node_modules/@openzeppelin/contracts/token/ERC20/ERC20.sol";

import "node_modules/@openzeppelin/contracts/access/Ownable.sol";

import "./Counter.sol";




contract factory {
    event TokenCreated(
        address indexed tokenAddress,
        address indexed owner,
        uint256 initialSupply
    );

    

    function createtoken(
        address owner,
        string memory name,
        string memory symbol,
        uint256 amount
    ) public returns (address) {
        MyToken token = new MyToken(owner, name, symbol, amount);

        emit TokenCreated(address(token), owner, amount);

        return address(token);
    }

   
}
