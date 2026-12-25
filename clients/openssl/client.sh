#!/usr/bin/env bash
set -euo pipefail
OSSL=/opt/ossl35/bin/openssl
export LD_LIBRARY_PATH=/opt/ossl35/lib
HOST="${1:-127.0.0.1}"
PORT="${2:-4433}"
GROUPS="${3:-X25519MLKEM768}"
exec "$OSSL" s_client -connect "$HOST:$PORT" -tls1_3 -groups "$GROUPS" -brief </dev/null
