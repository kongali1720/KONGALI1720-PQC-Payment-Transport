#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

if ! command -v forge >/dev/null 2>&1; then
  echo "ERROR: forge (Foundry) belum terpasang di WSL."
  exit 1
fi

: "${SEPOLIA_RPC_URL:?Set SEPOLIA_RPC_URL terlebih dahulu (contoh: https://rpc.sepolia.org)}"
: "${PRIVATE_KEY:?Set PRIVATE_KEY deployer testnet terlebih dahulu (0x...)}"

echo "== Deploy AnchorRegistry ke Sepolia =="
forge script script/DeployAnchorRegistry.s.sol:DeployAnchorRegistry \
  --rpc-url "$SEPOLIA_RPC_URL" \
  --broadcast \
  --slow \
  -vv

echo "DEPLOY_SEPOLIA=OK"
