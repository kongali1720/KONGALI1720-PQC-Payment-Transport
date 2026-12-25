#!/usr/bin/env bash
# KONGALI1720 — klien OpenSSL 3.5, hybrid dipaksa.
#
# Pemakaian: clients/openssl/client.sh [host] [port] [sni]
#   ALLOW_FALLBACK=1  → tawarkan X25519MLKEM768:X25519 dan tandai sesi turun
#                       sebagai harvest-risk=yes (exit 10)
# Default: hanya X25519MLKEM768. Tidak ada fallback diam-diam.
#
# Kode keluar: 0 hybrid, 10 classic/downgrade, 20 handshake gagal,
#              24 timeout, 30 verifikasi gagal.
set -euo pipefail
cd "$(dirname "$0")/../.."
# shellcheck source-path=SCRIPTDIR
# shellcheck source=../../scripts/env.sh
. scripts/env.sh

HOST="${1:-127.0.0.1}"
PORT="${2:-4433}"
SNI="${3:-localhost}"
ALLOW_FALLBACK="${ALLOW_FALLBACK:-0}"

GROUP="X25519MLKEM768"
if [ "$ALLOW_FALLBACK" = "1" ]; then
  GROUP="X25519MLKEM768:X25519"
fi

BUNDLE=pki/ca/bundle.crt
if [ ! -f "$BUNDLE" ]; then
  echo "result=fail"; echo "reason=ca"; echo "error=$BUNDLE belum ada (jalankan make certs)"
  exit 21
fi

mkdir -p logs
STAMP="$(date +%Y%m%dT%H%M%S)-$$"
RAW="logs/raw-$STAMP.log"
OUT="logs/openssl-client-$STAMP.log"

set +e
printf 'GET / HTTP/1.0\r\n\r\n' | timeout 15 "$OSSL" s_client \
  -connect "$HOST:$PORT" \
  -servername "$SNI" \
  -tls1_3 \
  -groups "$GROUP" \
  -CAfile "$BUNDLE" \
  -verify_hostname "$SNI" \
  -verify_return_error \
  -brief > "$RAW" 2>&1
rc=$?
set -e

group="$(sed -n 's/^Negotiated TLS1\.3 group: *//p' "$RAW" | head -1)"
# Sesi klasik tidak mencetak baris "Negotiated TLS1.3 group"; yang muncul
# "Peer Temp Key: X25519, 253 bits". Ambil namanya saja.
if [ -z "$group" ]; then
  group="$(sed -n 's/^Peer Temp Key: *\([^,]*\),.*/\1/p' "$RAW" | head -1 | tr -d ' ')"
fi
sig="$(sed -n 's/^Signature type: *//p' "$RAW" | head -1)"
verif="$(sed -n 's/^Verification: *//p' "$RAW" | head -1)"

if grep -qiE 'X25519MLKEM768|SecP256r1MLKEM768|SecP384r1MLKEM1024' <<<"$group"; then
  transport=hybrid
elif [ -n "$group" ]; then
  transport=classic
else
  transport=none
fi

if grep -qiE 'ML-DSA|mldsa' <<<"$sig"; then
  auth=hybrid
elif [ -n "$sig" ]; then
  auth=classic
else
  auth=none
fi

{
  echo "ts=$STAMP"
  echo "target=$HOST:$PORT sni=$SNI"
  echo "requested_group=$GROUP"
  echo "negotiated_group=${group:-none}"
  echo "peer_sigtype=${sig:-none}"
  echo "verification=${verif:-none}"
  echo "transport=$transport"
  echo "auth=$auth"
  if [ "$transport" = "classic" ]; then
    echo "harvest-risk=yes"
  fi
} | tee "$OUT"

if [ "$rc" -ne 0 ]; then
  code=20
  case "$rc" in
    124) code=24 ;;
    1)   grep -qiE 'verify error|certificate verify failed|Verification error' "$RAW" && code=30 ;;
  esac
  echo "result=fail rc=$code"
  echo "error=$(grep -m1 -E 'error:|verify error' "$RAW" | cut -c1-200)"
  exit "$code"
fi

case "$transport" in
  hybrid)  echo "result=pass";           exit 0 ;;
  classic) echo "result=pass-downgrade"; exit 10 ;;
  *)       echo "result=unknown";        exit 21 ;;
esac
