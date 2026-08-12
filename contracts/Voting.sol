// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Voting {
    struct Proposal {
        string name;
        uint256 voteCount;
    }

    address public admin;
    mapping(address => bool) public voters;
    mapping(address => bool) public hasVoted;
    Proposal[] public proposals;

    modifier onlyAdmin() { require(msg.sender == admin, "Only admin"); _; }

    constructor(string[] memory proposalNames) {
        admin = msg.sender;
        for (uint256 i = 0; i < proposalNames.length; i++) {
            proposals.push(Proposal({ name: proposalNames[i], voteCount: 0 }));
        }
    }

    function registerVoter(address voter) external onlyAdmin {
        voters[voter] = true;
    }

    function vote(uint256 proposalIndex) external {
        require(voters[msg.sender], "Not authorized to vote");
        require(!hasVoted[msg.sender], "Already voted");
        require(proposalIndex < proposals.length, "Invalid proposal index");

        hasVoted[msg.sender] = true;
        proposals[proposalIndex].voteCount++;
    }

    function getWinner() external view returns (string memory winnerName, uint256 winningVotes) {
        uint256 winningVoteCount = 0;
        uint256 winningIndex = 0;
        for (uint256 i = 0; i < proposals.length; i++) {
            if (proposals[i].voteCount > winningVoteCount) {
                winningVoteCount = proposals[i].voteCount;
                winningIndex = i;
            }
        }
        return (proposals[winningIndex].name, proposals[winningIndex].voteCount);
    }
}