// SPDX-License-Identifier: MIT
pragma solidity ^0.8.31;

contract JamesEssexGrowthDemo {
    string public message = "Hi Coinbase Recruiter! James Essex - Sr SWE Frontend (Growth & App Infra) #GCFE05US-GAI applicant. Scaling to 1 Bil+ users w/ React/TS. Economic freedom onchain! Deployed 2026-02-06 by jamesessex.base.eth. Demo repo: https://github.com/JMEssex/james-essex-coinbase-growth-demo";
    
    address public immutable deployer;

    event GreetingUpdated(string newMessage, address updater);

    constructor() {
        deployer = msg.sender;
    }

    function updateMessage(string memory newMessage) public {
        require(msg.sender == deployer, "Only the deployer can update the message");
        message = newMessage;
        emit GreetingUpdated(newMessage, msg.sender);
    }

    function greet() public view returns (string memory) {
        return message;
    }
}