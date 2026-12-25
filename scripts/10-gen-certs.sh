#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

OSSL=/opt/ossl35/bin/openssl
export LD_LIBRARY_PATH=/opt/ossl35/lib
PKI=pki
DAYS=30

rm -rf "$PKI"; mkdir -p "$PKI/ca" "$PKI/leaf"

"$OSSL" req -x509 -newkey ec -pkeyopt ec_paramgen_curve:P-256 \
  -keyout "$PKI/ca/ec-ca.key" -out "$PKI/ca/ec-ca.crt" \
  -days "$DAYS" -nodes -subj "/CN=KONGALI1720 Test CA EC" \
  -addext "basicConstraints=critical,CA:TRUE" \
  -addext "keyUsage=critical,keyCertSign,cRLSign" 2>/dev/null

"$OSSL" genpkey -algorithm ML-DSA-65 -out "$PKI/ca/pqc-ca.key"
"$OSSL" req -x509 -new -key "$PKI/ca/pqc-ca.key" -out "$PKI/ca/pqc-ca.crt" \
  -days "$DAYS" -subj "/CN=KONGALI1720 Test CA PQC" \
  -addext "basicConstraints=critical,CA:TRUE" \
  -addext "keyUsage=critical,keyCertSign,cRLSign"

"$OSSL" req -x509 -newkey ec -pkeyopt ec_paramgen_curve:P-256 \
  -keyout "$PKI/leaf/ec.key" -out "$PKI/leaf/ec.crt" \
  -days "$DAYS" -nodes -subj "/CN=localhost" \
  -addext "subjectAltName=DNS:localhost,IP:127.0.0.1" 2>/dev/null

"$OSSL" genpkey -algorithm ML-DSA-65 -out "$PKI/leaf/mldsa65.key"
"$OSSL" req -x509 -new -key "$PKI/leaf/mldsa65.key" -out "$PKI/leaf/mldsa65.crt" \
  -days "$DAYS" -subj "/CN=localhost" \
  -addext "subjectAltName=DNS:localhost,IP:127.0.0.1"

echo "sertifikat dibuat di $PKI/"
