#!/usr/bin/env bash
# Fixture 1 — hybrid-only.
# Server hanya mau X25519MLKEM768 dan menyajikan sertifikat ML-DSA-65 (cert2)
# lewat SNI localhost. Klien hybrid-forced harus lulus tanpa fallback.
#
# Pemakaian: 01-hybrid-only.sh [port] [accept]
set -euo pipefail
cd "$(dirname "$0")/../.."
# shellcheck source=../../scripts/env.sh
. scripts/env.sh

PORT="${1:-4433}"
ACCEPT="${2:-1}"

exec "$OSSL" s_server \
  -accept "127.0.0.1:$PORT" \
  -tls1_3 \
  -groups X25519MLKEM768 \
  -cert pki/leaf/ec.crt -key pki/leaf/ec.key \
  -cert2 pki/leaf/mldsa65.crt -key2 pki/leaf/mldsa65.key \
  -servername localhost \
  -CAfile pki/ca/bundle.crt \
  -www -naccept "$ACCEPT"
