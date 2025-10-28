// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Script.sol";
import "../src/VoteToken.sol";

contract DeployVotingToken is Script {
    function run() external {
        // Default Anvil private key (first account)
        uint256 deployerKey = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(deployerKey);

        // Deploy token: name, symbol, initialSupply
        VoteToken token = new VoteToken(
            "Vote Token",
            "VOTE",
            1000000 * 10**18
        );

        vm.stopBroadcast();
    }
}
