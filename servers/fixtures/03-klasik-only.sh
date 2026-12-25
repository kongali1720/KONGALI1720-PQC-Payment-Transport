#!/usr/bin/env bash
set -euo pipefail
OSSL=/opt/ossl35/bin/openssl
export LD_LIBRARY_PATH=/opt/ossl35/lib
HOST="${1:-127.0.0.1}"
PORT="${2:-4433}"
echo "[fixture-3:klasik-only] target=$HOST:$PORT policy=fallback-classic-only"
if timeout 5 "$OSSL" s_client -connect "$HOST:$PORT" -tls1_3 -groups X25519 -brief </dev/null 2>&1 | grep -q "X25519"; then
  echo "RESULT=PASS TAG=transport=classic harvest-risk=yes"
  exit 0
fi
echo "RESULT=FAIL TAG=downgrade-rejected"
exit 1
