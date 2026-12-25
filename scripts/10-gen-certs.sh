#!/usr/bin/env bash
# KONGALI1720 — PKI uji: CA ECDSA P-256 dan CA ML-DSA-65, leaf ditandatangani CA.
# Leaf self-signed TIDAK cukup: verifikasi klien harus lulus lewat rantai CA.
#
# Nama host:
#   localhost      → leaf ECDSA P-256 (classic auth, cocok untuk semua klien)
#   pqc.localhost  → leaf ML-DSA-65  (hybrid auth, butuh klien yang membawa
#                    ML-DSA di signature_algorithms_cert; Go 1.27+ tidak)
set -euo pipefail
cd "$(dirname "$0")/.."
# shellcheck source-path=SCRIPTDIR
# shellcheck source=env.sh
. scripts/env.sh

PKI=pki
DAYS=30

rm -rf "$PKI"; mkdir -p "$PKI/ca" "$PKI/leaf"

# ---------- CA klasik: ECDSA P-256 ----------
"$OSSL" req -x509 -newkey ec -pkeyopt ec_paramgen_curve:P-256 \
  -keyout "$PKI/ca/ec-ca.key" -out "$PKI/ca/ec-ca.crt" \
  -days "$DAYS" -nodes -subj "/CN=KONGALI1720 Test CA EC" \
  -addext "basicConstraints=critical,CA:TRUE,pathlen:0" \
  -addext "keyUsage=critical,keyCertSign,cRLSign" 2>/dev/null

# ---------- CA PQC: ML-DSA-65 ----------
"$OSSL" genpkey -algorithm ML-DSA-65 -out "$PKI/ca/pqc-ca.key"
"$OSSL" req -x509 -new -key "$PKI/ca/pqc-ca.key" -out "$PKI/ca/pqc-ca.crt" \
  -days "$DAYS" -subj "/CN=KONGALI1720 Test CA PQC" \
  -addext "basicConstraints=critical,CA:TRUE,pathlen:0" \
  -addext "keyUsage=critical,keyCertSign,cRLSign"

# ---------- ekstensi leaf ----------
cat > "$PKI/leaf/leaf-ec.ext" <<'EXT'
basicConstraints=critical,CA:FALSE
keyUsage=critical,digitalSignature
extendedKeyUsage=serverAuth
subjectAltName=DNS:localhost,IP:127.0.0.1
EXT

cat > "$PKI/leaf/leaf-pqc.ext" <<'EXT'
basicConstraints=critical,CA:FALSE
keyUsage=critical,digitalSignature
extendedKeyUsage=serverAuth
subjectAltName=DNS:pqc.localhost,DNS:localhost,IP:127.0.0.1
EXT

# ---------- leaf ECDSA P-256, ditandatangani CA EC ----------
"$OSSL" req -new -newkey ec -pkeyopt ec_paramgen_curve:P-256 \
  -keyout "$PKI/leaf/ec.key" -out "$PKI/leaf/ec.csr" -nodes \
  -subj "/CN=localhost" 2>/dev/null
"$OSSL" x509 -req -in "$PKI/leaf/ec.csr" \
  -CA "$PKI/ca/ec-ca.crt" -CAkey "$PKI/ca/ec-ca.key" -CAcreateserial \
  -out "$PKI/leaf/ec.crt" -days "$DAYS" -extfile "$PKI/leaf/leaf-ec.ext" 2>/dev/null

# ---------- leaf ML-DSA-65, ditandatangani CA PQC ----------
"$OSSL" genpkey -algorithm ML-DSA-65 -out "$PKI/leaf/mldsa65.key"
"$OSSL" req -new -key "$PKI/leaf/mldsa65.key" -out "$PKI/leaf/mldsa65.csr" \
  -subj "/CN=pqc.localhost"
"$OSSL" x509 -req -in "$PKI/leaf/mldsa65.csr" \
  -CA "$PKI/ca/pqc-ca.crt" -CAkey "$PKI/ca/pqc-ca.key" -CAcreateserial \
  -out "$PKI/leaf/mldsa65.crt" -days "$DAYS" -extfile "$PKI/leaf/leaf-pqc.ext"

# ---------- bundle CA untuk -CAfile / -ca ----------
cat "$PKI/ca/ec-ca.crt" "$PKI/ca/pqc-ca.crt" > "$PKI/ca/bundle.crt"

# ---------- verifikasi rantai ----------
"$OSSL" verify -CAfile "$PKI/ca/bundle.crt" "$PKI/leaf/ec.crt"
"$OSSL" verify -CAfile "$PKI/ca/bundle.crt" "$PKI/leaf/mldsa65.crt"

echo "sertifikat dibuat di $PKI/"
