#!/usr/bin/env bash
set -euo pipefail
OSSL=/opt/ossl35/bin/openssl
export LD_LIBRARY_PATH=/opt/ossl35/lib
HOST="${1:-127.0.0.1}"
PORT="${2:-4433}"
CA_PQC="pki/ca/pqc-ca.crt"
echo "[fixture-4:cert-pqc-grup-klasik] target=$HOST:$PORT expect=FAIL-AUTH"
if [ ! -f "$CA_PQC" ]; then
  echo "SKIP: $CA_PQC belum ada (jalankan make certs)"
  exit 2
fi
if timeout 5 "$OSSL" s_client -connect "$HOST:$PORT" -tls1_3 -groups X25519 -CAfile "$CA_PQC" -verify_return_error </dev/null >/dev/null 2>&1; then
  echo "RESULT=UNEXPECTED_PASS TAG=auth-bypass-check"
  exit 1
fi
echo "RESULT=PASS_EXPECTED_FAIL TAG=auth-not-hybrid"
exit 0
