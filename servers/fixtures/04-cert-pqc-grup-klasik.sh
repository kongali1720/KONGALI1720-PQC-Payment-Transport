#!/usr/bin/env bash
# Fixture 4 — sertifikat PQC (ML-DSA-65) tetapi grup klasik-only (X25519).
# Membuktikan bahwa otentikasi pasca-kuantum TIDAK menyelamatkan key exchange
# klasik: klien hybrid-forced wajib gagal pada negosiasi transport (exit 20).
# Klien dengan ALLOW_FALLBACK=1 akan mendapat transport=classic + auth=hybrid,
# tetap harvest-risk=yes, dan bukan sesi hybrid (exit 10).
#
# Pemakaian: 04-cert-pqc-grup-klasik.sh [port] [accept]
set -euo pipefail
cd "$(dirname "$0")/../.."
# shellcheck source-path=SCRIPTDIR
# shellcheck source=../../scripts/env.sh
. scripts/env.sh

PORT="${1:-4436}"
ACCEPT="${2:-1}"

exec "$OSSL" s_server \
  -accept "127.0.0.1:$PORT" \
  -tls1_3 \
  -groups X25519 \
  -cert pki/leaf/mldsa65.crt -key pki/leaf/mldsa65.key \
  -CAfile pki/ca/bundle.crt \
  -www -naccept "$ACCEPT"
