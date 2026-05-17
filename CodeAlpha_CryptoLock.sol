// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract CryptoLock {
    
    struct Deposit {
        uint256 amount;
        uint256 unlockTime;
    }
    
    mapping(address => Deposit) public deposits;
    
    event Deposited(address indexed user, uint256 amount, uint256 unlockTime);
    event Withdrawn(address indexed user, uint256 amount);
    
    function deposit(uint256 lockDurationInSeconds) external payable {
        require(msg.value > 0, "Must send some ETH");
        require(
            deposits[msg.sender].amount == 0, 
            "Already have an active deposit"
        );
        
        uint256 unlockTime = block.timestamp + lockDurationInSeconds;
        
        deposits[msg.sender] = Deposit({
            amount: msg.value,
            unlockTime: unlockTime
        });
        
        emit Deposited(msg.sender, msg.value, unlockTime);
    }
    
    function withdraw() external {
        Deposit storage userDeposit = deposits[msg.sender];
        
        require(userDeposit.amount > 0, "No deposit found");
        require(
            block.timestamp >= userDeposit.unlockTime, 
            "Tokens are still locked!"
        );
        
        uint256 amount = userDeposit.amount;
        delete deposits[msg.sender];
        
        (bool success, ) = msg.sender.call{value: amount}("");
        require(success, "Withdrawal failed");
        
        emit Withdrawn(msg.sender, amount);
    }
    
    function getUnlockTime(address user) public view returns (uint256) {
        return deposits[user].unlockTime;
    }
    
    function getDepositAmount(address user) public view returns (uint256) {
        return deposits[user].amount;
    }
}