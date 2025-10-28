🗳️ Token Voting System
Overview

A simple smart contract system combining ERC20 tokens and on-chain voting.
Users use VoteTokens (VOTE) to vote on proposals transparently.

Features

Mint, burn, and transfer tokens

Create and vote on proposals

One token = one vote

Results visible on-chain

Structure
src/
 ├── VoteToken.sol
 └── VotingSystem.sol
lib/
 └── openzeppelin-contracts/

 Setup
forge install OpenZeppelin/openzeppelin-contracts
forge build
forge test

Key Contracts
VoteToken.sol

ERC20 token used for voting.

mint() – create new tokens (owner only)

burn() – destroy tokens

getBalance() – check token balance

sendTokens() – transfer tokens

VotingSystem.sol

Manages proposals and votes.

createProposal() – add a proposal

vote() – cast votes using tokens

getResults() – view total votes

License

MIT License © 2025