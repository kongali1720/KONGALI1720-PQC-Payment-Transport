#!/usr/bin/env python3
"""Print compact readiness & inventory summary for KONGALI1720-PQC-Payment-Transport."""
from pathlib import Path
import subprocess


def run_git(args: list[str]) -> str:
    res = subprocess.run(["git", *args], capture_output=True, text=True, check=False)
    return res.stdout.strip()


def main() -> None:
    root = Path(".")
    groups = {
        "docs": sorted(p.name for p in (root / "docs").glob("*") if p.is_file()),
        "fixtures": sorted(p.name for p in (root / "servers/fixtures").glob("*") if p.is_file()),
        "scripts": sorted(p.name for p in (root / "scripts").glob("*") if p.is_file()),
        "contracts": sorted(p.name for p in (root / "contracts").glob("*") if p.is_file()),
        "foundry": [p for p in ("foundry.toml", "script/DeployAnchorRegistry.s.sol", "test/AnchorRegistry.t.sol") if (root / p).exists()],
        "schemas": sorted(p.name for p in (root / "schemas").glob("*") if p.is_file()),
    }
    print("REPO=KONGALI1720-PQC-Payment-Transport")
    print("HEAD=" + run_git(["rev-parse", "--short", "HEAD"]))
    print("REMOTE=" + run_git(["remote", "get-url", "origin"]))
    for k, items in groups.items():
        print(f"{k} ({len(items)}): {', '.join(items)}")


if __name__ == "__main__":
    main()
