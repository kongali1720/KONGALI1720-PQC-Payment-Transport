# shellcheck shell=bash
# scripts/env.sh — resolve prefix OpenSSL 3.5 dan set variabel lingkungan.
# Sumber: . scripts/env.sh
#
# Urutan pencarian (fail-closed: kalau tidak ada prefix valid, skrip berhenti):
#   1. OSSL_PREFIX     (kalau dipasang eksplisit — wajib ada, tidak ada fallback)
#   2. OSSL35_PREFIX   (kalau dipasang eksplisit — wajib ada)
#   3. /opt/ossl35     (default `make build` dengan sudo)
#   4. $HOME/ossl35    (build tanpa sudo; jalankan `make build` dengan
#                       OSSL_PREFIX=$HOME/ossl35)
#
# Prefix eksplisit tidak pernah di-fallback: salah tunjuk harus gagal, bukan
# diam-diam pindah ke prefix lain.

# Dipanggil saat di-source: return 1 menghentikan skrip pemanggil (set -e).
# Kalau env.sh dieksekusi langsung, exit 1.
# shellcheck disable=SC2317
_kongali_fail() {
  echo "$1" >&2
  return 1 2>/dev/null || exit 1
}

if [ -n "${OSSL_PREFIX:-}" ]; then
  [ -x "$OSSL_PREFIX/bin/openssl" ] || {
    _kongali_fail "FAIL-CLOSED: bin/openssl tidak ada di OSSL_PREFIX=$OSSL_PREFIX"
    return 1 2>/dev/null || exit 1
  }
elif [ -n "${OSSL35_PREFIX:-}" ]; then
  [ -x "$OSSL35_PREFIX/bin/openssl" ] || {
    _kongali_fail "FAIL-CLOSED: bin/openssl tidak ada di OSSL35_PREFIX=$OSSL35_PREFIX"
    return 1 2>/dev/null || exit 1
  }
  OSSL_PREFIX="$OSSL35_PREFIX"
else
  for cand in /opt/ossl35 "$HOME/ossl35"; do
    if [ -x "$cand/bin/openssl" ]; then
      OSSL_PREFIX="$cand"
      break
    fi
  done
  [ -n "${OSSL_PREFIX:-}" ] || {
    echo "FAIL-CLOSED: OpenSSL 3.5 tidak ditemukan di /opt/ossl35 maupun $HOME/ossl35." >&2
    echo "Jalankan: make build   (atau OSSL_PREFIX=\$HOME/ossl35 make build)" >&2
    return 1 2>/dev/null || exit 1
  }
fi

OSSL="$OSSL_PREFIX/bin/openssl"
OSSL_LIB="$OSSL_PREFIX/lib64"
[ -d "$OSSL_LIB" ] || OSSL_LIB="$OSSL_PREFIX/lib"
export OSSL OSSL_PREFIX OSSL35_PREFIX="$OSSL_PREFIX"
export PATH="$OSSL_PREFIX/bin:$PATH"
export LD_LIBRARY_PATH="$OSSL_LIB${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
if [ -d "$OSSL_LIB/ossl-modules" ]; then
  export OPENSSL_MODULES="$OSSL_LIB/ossl-modules"
fi
if [ -f "$OSSL_PREFIX/ssl/openssl.cnf" ]; then
  export OPENSSL_CONF="$OSSL_PREFIX/ssl/openssl.cnf"
fi

# Gate: jangan pernah lanjut dengan OpenSSL 3.0.x.
case "$("$OSSL" version 2>/dev/null)" in
  "OpenSSL 3.5"*) ;;
  *)
    echo "Butuh OpenSSL 3.5, dapat: $("$OSSL" version 2>&1)" >&2
    return 1 2>/dev/null || exit 1
    ;;
esac
