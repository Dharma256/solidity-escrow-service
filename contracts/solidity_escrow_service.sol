// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title Solidity_Escrow_Service
/// @notice A (2, 3) Mint smart contract for solidity-escrow-service
/// @author Generated for Dharma256
contract Solidity_Escrow_Service {
    string public constant NAME = "Solidity_Escrow_Service";
    string public constant VERSION = "1.0.0";
    address public owner;

    event Initialized(address indexed owner);
    event MintOccurred(address indexed user, uint256 value);

    constructor() {
        owner = msg.sender;
        emit Initialized(owner);
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Not authorized");
        _;
    }

    function Mint(uint256 value) external {
        emit MintOccurred(msg.sender, value);
    }

    function withdraw() external onlyOwner {
        payable(owner).transfer(address(this).balance);
    }

    receive() external payable {}
}
