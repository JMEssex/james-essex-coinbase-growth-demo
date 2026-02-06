// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "remix_tests.sol";    // Remix built-in testing library
import "../contracts/JamesEssexGrowthDemo.sol";

contract JamesEssexGrowthDemoTest {

    JamesEssexGrowthDemo demo;
    address deployerFromDeployment;

    function beforeAll() public {
        demo = new JamesEssexGrowthDemo();
        deployerFromDeployment = address(this); 
    }

    function checkInitialMessage() public {
        // Instead of duplicating the full long string, we check for key unique substrings
        // This makes the test far less brittle if wording is tweaked later
        string memory actual = demo.greet();

        Assert.ok(
            bytes(actual).length > 100 && bytes(actual).length < 500,
            "Message should be non-empty and reasonable length"
        );

        Assert.ok(
            strContains(actual, "James Essex"),
            "Message should contain applicant name"
        );

        Assert.ok(
            strContains(actual, "GCFE05US-GAI"),
            "Message should contain job number"
        );

        Assert.ok(
            strContains(actual, "economic freedom"),
            "Message should reference Coinbase mission"
        );

        Assert.ok(
            strContains(actual, "jamesessex.base.eth"),
            "Message should include Basename"
        );
    }

    function testUpdateMessageAsOwner() public {
        string memory newMsg = "Updated: Excited to help scale Coinbase Growth to 1B+ users!";

        demo.updateMessage(newMsg);

        Assert.equal(
            demo.greet(),
            newMsg,
            "Message should update correctly when called by owner"
        );
    }

    function testUpdateMessageAsNonOwnerShouldRevert() public {
        // Switch to a different account (Remix supports #sender directive)
        // account-1 is usually a different address in Remix test environment
        string memory attempt = "Unauthorized attempt";

        try demo.updateMessage(attempt) {
            Assert.ok(false, "Non-owner should not be allowed to update");
        } catch Error(string memory reason) {
            Assert.equal(
                reason,
                "Only deployer can update",
                "Revert reason should match the require message"
            );
        } catch {
            Assert.ok(false, "Unexpected revert type");
        }
    }

    function checkDeployerIsSetCorrectly() public {
        Assert.equal(
            demo.deployer(),
            deployerFromDeployment,
            "Immutable deployer should match the actual deploying address"
        );
    }

    function testUpdateMessageEmptyString() public {
        string memory empty = "";

        demo.updateMessage(empty);

        Assert.equal(
            demo.greet(),
            empty,
            "Empty string update should be allowed"
        );
    }

    // Helper function (Remix allows this in test files)
    function strContains(string memory haystack, string memory needle) internal pure returns (bool) {
        if (bytes(needle).length == 0) return true;
        if (bytes(haystack).length < bytes(needle).length) return false;

        for (uint i = 0; i <= bytes(haystack).length - bytes(needle).length; i++) {
            bool found = true;
            for (uint j = 0; j < bytes(needle).length; j++) {
                if (bytes(haystack)[i + j] != bytes(needle)[j]) {
                    found = false;
                    break;
                }
            }
            if (found) return true;
        }
        return false;
    }
}
