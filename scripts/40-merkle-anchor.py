#!/usr/bin/env python3
"""KONGALI1720 Merkle batch root builder for pre-anchoring (EVM / Bitcoin)."""
import argparse
import hashlib
import json
from pathlib import Path


def sha256_bytes(data: bytes) -> bytes:
    return hashlib.sha256(data).digest()


def leaf_hash(line: str, domain_sep: bytes) -> bytes:
    return sha256_bytes(domain_sep + line.strip().encode("utf-8"))


def parent_hash(left: bytes, right: bytes, domain_sep: bytes) -> bytes:
    return sha256_bytes(domain_sep + left + right)


def build_tree(leaves: list[bytes], domain_sep: bytes) -> tuple[bytes, list[list[str]]]:
    if not leaves:
        empty_root = sha256_bytes(domain_sep + b"EMPTY_BATCH")
        return empty_root, []

    levels: list[list[bytes]] = [leaves[:]]
    while len(levels[-1]) > 1:
        curr = levels[-1]
        if len(curr) % 2 == 1:
            curr = curr + [curr[-1]]  # duplicate odd leaf (Bitcoin-style)
        nxt = [
            parent_hash(curr[i], curr[i + 1], domain_sep)
            for i in range(0, len(curr), 2)
        ]
        levels.append(nxt)

    root = levels[-1][0]
    hex_levels = [[h.hex() for h in lvl] for lvl in levels]
    return root, hex_levels


def build_proofs(hex_levels: list[list[str]]) -> list[dict]:
    if not hex_levels:
        return []
    proofs = []
    n_leaves = len(hex_levels[0])
    for idx in range(n_leaves):
        pos = idx
        steps = []
        for lvl in hex_levels[:-1]:
            padded = lvl + [lvl[-1]] if len(lvl) % 2 == 1 else lvl
            if pos % 2 == 0:
                sibling = padded[pos + 1]
                side = "right"
            else:
                sibling = padded[pos - 1]
                side = "left"
            steps.append({"side": side, "hash": sibling})
            pos //= 2
        proofs.append({"index": idx, "leaf": hex_levels[0][idx], "proof": steps})
    return proofs


def main() -> None:
    parser = argparse.ArgumentParser(description="Compute Merkle root for KONGALI1720 tx log batch")
    parser.add_argument("--input", required=True, help="Path to newline-delimited tx log/JSONL")
    parser.add_argument("--output", required=True, help="Output JSON anchor manifest path")
    parser.add_argument("--target", default="evm-testnet", choices=["evm-testnet", "btc-testnet", "fabric-audit"])
    args = parser.parse_args()

    src = Path(args.input)
    lines = [ln for ln in src.read_text(encoding="utf-8").splitlines() if ln.strip()]

    domain_sep = f"KONGALI1720:MERKLE:{args.target}:".encode("utf-8")
    leaves = [leaf_hash(ln, domain_sep) for ln in lines]
    root, levels = build_tree(leaves, domain_sep)
    proofs = build_proofs(levels)

    payload = {
        "schema": "kongali1720.merkle-anchor.v1",
        "target": args.target,
        "hash_alg": "SHA-256",
        "leaf_count": len(lines),
        "merkle_root_hex": root.hex(),
        "merkle_root_0x": "0x" + root.hex(),
        "proofs": proofs,
    }

    dst = Path(args.output)
    dst.parent.mkdir(parents=True, exist_ok=True)
    dst.write_text(json.dumps(payload, indent=2) + "\n", encoding="utf-8")
    print(f"MERKLE_ROOT=0x{root.hex()} LEAVES={len(lines)} TARGET={args.target} OUT={dst}")


if __name__ == "__main__":
    main()
