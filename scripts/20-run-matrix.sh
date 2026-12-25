#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

OSSL=/opt/ossl35/bin/openssl
export LD_LIBRARY_PATH=/opt/ossl35/lib
STAMP="$(date +%Y%m%dT%H%M%S)"
OUT="logs/matrix-$STAMP.log"

echo "== KONGALI1720 matrix $STAMP ==" | tee "$OUT"
echo "openssl: $("$OSSL" version)" | tee -a "$OUT"

for f in servers/fixtures/*.sh; do
  [ -e "$f" ] || { echo "belum ada fixture"; exit 0; }
  name="$(basename "$f" .sh)"
  echo "-- fixture: $name" | tee -a "$OUT"
  bash "$f" | tee -a "$OUT" || echo "   fixture gagal" | tee -a "$OUT"
done

echo "log: $OUT"
