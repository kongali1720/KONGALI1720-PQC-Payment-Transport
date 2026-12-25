// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title KONGALI1720 AnchorRegistry (Testnet Draft)
/// @notice Menyimpan Merkle root batch transaksi & metadata audit pasca-settlement.
contract AnchorRegistry {
    struct AnchorRecord {
        bytes32 merkleRoot;
        bytes32 targetDomain;
        uint32 leafCount;
        uint64 anchoredAt;
        address submitter;
    }

    address public immutable owner;
    mapping(bytes32 => AnchorRecord) public anchors;

    event BatchAnchored(
        bytes32 indexed batchId,
        bytes32 indexed merkleRoot,
        bytes32 indexed targetDomain,
        uint32 leafCount,
        uint64 anchoredAt,
        address submitter
    );

    error Unauthorized();
    error AlreadyAnchored(bytes32 batchId);
    error ZeroRoot();

    constructor() {
        owner = msg.sender;
    }

    function anchorBatch(
        bytes32 batchId,
        bytes32 merkleRoot,
        bytes32 targetDomain,
        uint32 leafCount
    ) external {
        if (msg.sender != owner) revert Unauthorized();
        if (merkleRoot == bytes32(0)) revert ZeroRoot();
        if (anchors[batchId].anchoredAt != 0) revert AlreadyAnchored(batchId);

        uint64 ts = uint64(block.timestamp);
        anchors[batchId] = AnchorRecord({
            merkleRoot: merkleRoot,
            targetDomain: targetDomain,
            leafCount: leafCount,
            anchoredAt: ts,
            submitter: msg.sender
        });

        emit BatchAnchored(batchId, merkleRoot, targetDomain, leafCount, ts, msg.sender);
    }

    function verifyAnchor(bytes32 batchId, bytes32 expectedRoot) external view returns (bool) {
        return anchors[batchId].merkleRoot == expectedRoot && anchors[batchId].anchoredAt != 0;
    }
}
