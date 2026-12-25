#!/usr/bin/env bash
# Fixture 3 — klasik-only.
# Server hanya punya X25519. Klien hybrid-forced wajib gagal (fail-closed).
# Klien dengan ALLOW_FALLBACK=1 boleh turun, dan sesi harus ditandai
# transport=classic + harvest-risk=yes (exit 10), bukan dilaporkan sebagai lulus biasa.
#
# Pemakaian: 03-klasik-only.sh [port] [accept]
set -euo pipefail
cd "$(dirname "$0")/../.."
# shellcheck source=../../scripts/env.sh
. scripts/env.sh

PORT="${1:-4435}"
ACCEPT="${2:-1}"

exec "$OSSL" s_server \
  -accept "127.0.0.1:$PORT" \
  -tls1_3 \
  -groups X25519 \
  -cert pki/leaf/ec.crt -key pki/leaf/ec.key \
  -cert2 pki/leaf/mldsa65.crt -key2 pki/leaf/mldsa65.key \
  -servername localhost \
  -CAfile pki/ca/bundle.crt \
  -www -naccept "$ACCEPT"
