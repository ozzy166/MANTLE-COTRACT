// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract TimelockVault {
    mapping(address => uint256) public balances;
    mapping(address => uint256) public unlockTime;

    event Deposited(address indexed user, uint256 amount, uint256 unlockTimestamp);
    event Withdrawn(address indexed user, uint256 amount);

    function deposit(uint256 lockDurationInSeconds) external payable {
        require(msg.value > 0, "Must deposit ETH");
        balances[msg.sender] += msg.value;
        unlockTime[msg.sender] = block.timestamp + lockDurationInSeconds;

        emit Deposited(msg.sender, msg.value, unlockTime[msg.sender]);
    }

    function withdraw() external {
        require(balances[msg.sender] > 0, "No balance to withdraw");
        require(block.timestamp >= unlockTime[msg.sender], "Tokens are still locked");

        uint256 amount = balances[msg.sender];
        balances[msg.sender] = 0;

        (bool success, ) = payable(msg.sender).call{value: amount}("");
        require(success, "ETH transfer failed");

        emit Withdrawn(msg.sender, amount);
    }
}