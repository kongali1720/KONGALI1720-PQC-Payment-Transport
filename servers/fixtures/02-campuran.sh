#!/usr/bin/env bash
# Fixture 2 — campuran (hybrid + klasik).
# Server menawarkan X25519MLKEM768 dan X25519, dengan urutan hybrid lebih dulu.
# Klien hybrid-forced tetap harus mendapat hybrid; klien yang boleh fallback
# juga harus memilih hybrid selama server menyediakannya.
#
# Pemakaian: 02-campuran.sh [port] [accept]
set -euo pipefail
cd "$(dirname "$0")/../.."
# shellcheck source=../../scripts/env.sh
. scripts/env.sh

PORT="${1:-4434}"
ACCEPT="${2:-1}"

exec "$OSSL" s_server \
  -accept "127.0.0.1:$PORT" \
  -tls1_3 \
  -groups X25519MLKEM768:X25519 \
  -cert pki/leaf/ec.crt -key pki/leaf/ec.key \
  -cert2 pki/leaf/mldsa65.crt -key2 pki/leaf/mldsa65.key \
  -servername localhost \
  -CAfile pki/ca/bundle.crt \
  -www -naccept "$ACCEPT"
