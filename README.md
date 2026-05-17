# Crypto Locking Smart Contract

## Overview
A Crypto Locking Smart Contract built in Solidity where users can deposit and lock Ether for a specific duration. Developed as part of CodeAlpha Blockchain Development Internship.

## Features
- Deposit Ether with custom lock duration
- Time-lock enforcement using block.timestamp
- Early withdrawal blocked automatically
- Check deposit amount anytime
- Check unlock time anytime
- Secure withdrawal after lock period

## Technologies Used
- Solidity ^0.8.0
- Remix IDE
- Ethereum Blockchain

## How It Works
1. User deposits Ether with lock duration in seconds
2. Contract locks Ether until time expires
3. Early withdrawal attempt gets blocked
4. After lock period user can withdraw freely

## How to Run
1. Open Remix IDE (remix.ethereum.org)
2. Copy CryptoLock.sol code
3. Compile with Solidity compiler
4. Deploy on Remix VM (Value: 0)
5. Set Value to 1 Ether
6. Call deposit with lock duration
7. Try early withdrawal (blocked!)
8. Wait for lock time then withdraw ✅

## Example
- Deposit: 1 Ether
- Lock Duration: 60 seconds
- Early Withdraw: ❌ Blocked
- After 60s Withdraw: ✅ Success
