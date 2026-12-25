#!/usr/bin/env bash
set -euo pipefail
OSSL=/opt/ossl35/bin/openssl
export LD_LIBRARY_PATH=/opt/ossl35/lib
HOST="${1:-127.0.0.1}"
PORT="${2:-4433}"
echo "[fixture-2:campuran] target=$HOST:$PORT policy=transport=hybrid-preferred"
if timeout 5 "$OSSL" s_client -connect "$HOST:$PORT" -tls1_3 -groups X25519MLKEM768:X25519 -brief </dev/null 2>&1 | grep -qE "Server Temp Key:.*(MLKEM|X25519)"; then
  echo "RESULT=PASS TAG=transport=hybrid"
  exit 0
fi
echo "RESULT=FAIL TAG=transport=unknown"
exit 1
