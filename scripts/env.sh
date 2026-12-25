# shellcheck shell=bash
# scripts/env.sh — resolve prefix OpenSSL 3.5 dan set variabel lingkungan.
# Sumber: . scripts/env.sh
#
# Urutan pencarian:
#   1. OSSL_PREFIX (kalau dipasang eksplisit)
#   2. /opt/ossl35           (default `make build`)
#   3. $HOME/ossl35          (build tanpa sudo)

if [ -z "${OSSL_PREFIX:-}" ]; then
  if [ -x /opt/ossl35/bin/openssl ]; then
    OSSL_PREFIX=/opt/ossl35
  elif [ -x "$HOME/ossl35/bin/openssl" ]; then
    OSSL_PREFIX="$HOME/ossl35"
  else
    echo "OpenSSL 3.5 tidak ditemukan di /opt/ossl35 maupun $HOME/ossl35." >&2
    echo "Jalankan: make build" >&2
    exit 1
  fi
fi

OSSL="$OSSL_PREFIX/bin/openssl"
export OSSL OSSL_PREFIX
export LD_LIBRARY_PATH="$OSSL_PREFIX/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
if [ -f "$OSSL_PREFIX/ssl/openssl.cnf" ]; then
  export OPENSSL_CONF="$OSSL_PREFIX/ssl/openssl.cnf"
fi

# Gate: jangan pernah lanjut dengan OpenSSL 3.0.x.
case "$("$OSSL" version 2>/dev/null)" in
  "OpenSSL 3.5"*) ;;
  *) echo "Butuh OpenSSL 3.5, dapat: $("$OSSL" version 2>&1)" >&2; exit 1 ;;
esac
