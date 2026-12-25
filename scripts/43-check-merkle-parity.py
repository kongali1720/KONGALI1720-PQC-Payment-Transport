#!/usr/bin/env python3
"""Compare Merkle root output between Python (40-merkle-anchor.py) and Go (cmd/merkle-anchor)."""
import argparse
import json
from pathlib import Path
import shutil
import subprocess
import sys


def main() -> None:
    parser = argparse.ArgumentParser(description="Check Go vs Python Merkle root parity")
    parser.add_argument("--input", required=True, help="Input JSONL batch path")
    parser.add_argument("--target", default="evm-testnet", choices=["evm-testnet", "btc-testnet", "fabric-audit"])
    parser.add_argument("--work-dir", default="logs/parity", help="Working dir for temporary manifests")
    args = parser.parse_args()

    work = Path(args.work_dir)
    work.mkdir(parents=True, exist_ok=True)
    py_out = work / f"py-{args.target}.json"
    go_out = work / f"go-{args.target}.json"

    subprocess.run(
        [sys.executable, "scripts/40-merkle-anchor.py", "--input", args.input, "--output", str(py_out), "--target", args.target],
        check=True,
    )

    if shutil.which("go") is None:
        print("PARITY=SKIP reason=go_not_found")
        return

    subprocess.run(
        ["go", "run", "./cmd/merkle-anchor", "--input", args.input, "--output", str(go_out), "--target", args.target],
        check=True,
    )

    py_root = json.loads(py_out.read_text(encoding="utf-8"))["merkle_root_hex"]
    go_root = json.loads(go_out.read_text(encoding="utf-8"))["merkle_root_hex"]

    if py_root == go_root:
        print(f"PARITY=MATCH TARGET={args.target} ROOT=0x{py_root}")
    else:
        print(f"PARITY=MISMATCH TARGET={args.target} PY=0x{py_root} GO=0x{go_root}")
        sys.exit(1)


if __name__ == "__main__":
    main()
