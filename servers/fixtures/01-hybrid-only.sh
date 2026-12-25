#!/usr/bin/env bash
set -euo pipefail
OSSL=/opt/ossl35/bin/openssl
export LD_LIBRARY_PATH=/opt/ossl35/lib
HOST="${1:-127.0.0.1}"
PORT="${2:-4433}"
echo "[fixture-1:hybrid-only] target=$HOST:$PORT policy=transport=hybrid-only"
if timeout 5 "$OSSL" s_client -connect "$HOST:$PORT" -tls1_3 -groups X25519MLKEM768 -brief </dev/null 2>&1 | grep -qE "MLKEM|X25519MLKEM768"; then
  echo "RESULT=PASS TAG=transport=hybrid"
  exit 0
fi
echo "RESULT=FAIL TAG=hybrid-required"
exit 1
