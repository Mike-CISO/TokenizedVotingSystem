// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/VoteToken.sol";
import "../src/VotingSystem.sol";

contract DeployVotingSystem is Script {
    function run() external {
        uint256 deployerKey = vm.envUint("PRIVATE_KEY");

        // Replace this with your deployed VoteToken address
        address tokenAddress = 0x0000000000000000000000000000000000000000;

        vm.startBroadcast(deployerKey);

        VotingSystem votingContract = new VotingSystem(tokenAddress);

        // Token ownership transferred to VotingSystem so it can burn tokens
        VoteToken(tokenAddress).transferOwnership(address(votingContract));

        vm.stopBroadcast();
    }
}
