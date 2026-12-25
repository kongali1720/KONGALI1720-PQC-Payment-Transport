# --- KONGALI1720 fail-closed prefix guard (/opt/ossl35) ---
OSSL35_PREFIX="${OSSL35_PREFIX:-/opt/ossl35}"
OSSL35_BIN="${OSSL35_PREFIX}/bin/openssl"
OSSL35_LIB="${OSSL35_PREFIX}/lib64"
[ -d "$OSSL35_LIB" ] || OSSL35_LIB="${OSSL35_PREFIX}/lib"

if [ ! -x "$OSSL35_BIN" ]; then
  echo "FAIL-CLOSED: OpenSSL 3.5 tidak ditemukan di ${OSSL35_BIN}" >&2
  return 1 2>/dev/null || exit 1
fi

export PATH="${OSSL35_PREFIX}/bin:${PATH}"
export LD_LIBRARY_PATH="${OSSL35_LIB}${LD_LIBRARY_PATH:+:${LD_LIBRARY_PATH}}"
if [ -d "${OSSL35_LIB}/ossl-modules" ]; then
  export OPENSSL_MODULES="${OSSL35_LIB}/ossl-modules"
fi
# --- end guard ---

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
