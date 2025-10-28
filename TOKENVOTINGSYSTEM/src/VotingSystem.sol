// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
import "./VoteToken.sol";
import "openzeppelin-contracts/contracts/access/Ownable.sol";

contract VotingSystem is Ownable {
    VoteToken public voteToken;
    
    struct Proposal {
        string description;
        uint256 voteCount;
        bool executed;
    }
    
    Proposal[] public proposals;
    mapping(uint256 => mapping(address => bool)) public hasVoted;
    uint256 public votingEndTime;
    
    event ProposalCreated(uint256 proposalId, string description);
    event VoteCast(address indexed voter, uint256 proposalId, uint256 weight);
    event ProposalExecuted(uint256 proposalId);
    
    constructor(
        string memory tokenName,
        string memory tokenSymbol,
        uint256 initialSupply
    ) Ownable(msg.sender) {
        voteToken = new VoteToken(tokenName, tokenSymbol, initialSupply);
        votingEndTime = block.timestamp + 7 days;
    }
    
    function createProposal(string memory description) public onlyOwner {
        proposals.push(Proposal({
            description: description,
            voteCount: 0,
            executed: false
        }));
        
        emit ProposalCreated(proposals.length - 1, description);
    }
    
    function vote(uint256 proposalId, uint256 amount) public {
        require(block.timestamp < votingEndTime, "Voting period has ended");
        require(proposalId < proposals.length, "Invalid proposal ID");
        require(!hasVoted[proposalId][msg.sender], "Already voted");
        require(voteToken.balanceOf(msg.sender) >= amount, "Insufficient tokens");
        
        voteToken.transferFrom(msg.sender, address(this), amount);
        proposals[proposalId].voteCount += amount;
        hasVoted[proposalId][msg.sender] = true;
        
        emit VoteCast(msg.sender, proposalId, amount);
    }
    
    function executeProposal(uint256 proposalId) public onlyOwner {
        require(block.timestamp >= votingEndTime, "Voting period not ended");
        require(proposalId < proposals.length, "Invalid proposal ID");
        require(!proposals[proposalId].executed, "Proposal already executed");
        
        proposals[proposalId].executed = true;
        emit ProposalExecuted(proposalId);
    }
    
    function getProposalCount() public view returns (uint256) {
        return proposals.length;
    }
    
    function getProposal(uint256 proposalId) public view returns (string memory, uint256, bool) {
        require(proposalId < proposals.length, "Invalid proposal ID");
        Proposal memory p = proposals[proposalId];
        return (p.description, p.voteCount, p.executed);
    }
    
    function extendVotingPeriod(uint256 additionalTime) public onlyOwner {
        votingEndTime += additionalTime;
    }
}
