// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {AnchorRegistry} from "../contracts/AnchorRegistry.sol";

contract AnchorRegistryTest {
    AnchorRegistry internal registry;

    function setUp() public {
        registry = new AnchorRegistry();
    }

    function testAnchorAndVerify() public {
        bytes32 batchId = keccak256("KONGALI1720-BATCH-001");
        bytes32 root = keccak256("MERKLE-ROOT-SAMPLE");
        bytes32 domain = keccak256("KONGALI1720:MERKLE:evm-testnet:");

        registry.anchorBatch(batchId, root, domain, 2);
        bool ok = registry.verifyAnchor(batchId, root);
        require(ok, "verifyAnchor failed");

        bool wrongRoot = registry.verifyAnchor(batchId, bytes32(uint256(1)));
        require(!wrongRoot, "wrong root should fail");
    }
}
