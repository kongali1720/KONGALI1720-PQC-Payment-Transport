#!/usr/bin/env bash
# KONGALI1720 — build OpenSSL 3.5 ke prefix terpisah.
#
# Default PREFIX=/opt/ossl35 (butuh sudo). Kalau sudo tidak tersedia, pakai:
#   OSSL_PREFIX="$HOME/ossl35" bash scripts/00-build-ossl35.sh
# sehingga build berjalan tanpa sudo dan env.sh akan menemukannya.
set -euo pipefail

PREFIX="${OSSL_PREFIX:-/opt/ossl35}"
VER=3.5.0
SRC="$HOME/src"
JOBS="$(nproc)"

grep -qi microsoft /proc/version || echo "peringatan: /proc/version tidak menunjukkan WSL"

SUDO=""
if [ "$(id -u)" -ne 0 ]; then
  if sudo -n true 2>/dev/null; then
    SUDO="sudo"
  else
    case "$PREFIX" in
      "$HOME"/*) SUDO="" ;;
      *) echo "sudo tanpa password tidak tersedia; pakai OSSL_PREFIX=\$HOME/ossl35" >&2; exit 1 ;;
    esac
  fi
fi

if command -v apt-get >/dev/null; then
  if [ -n "$SUDO" ] || [ "$(id -u)" -eq 0 ]; then
    $SUDO apt-get update
    $SUDO apt-get install -y build-essential perl curl pkg-config libssl-dev
  else
    for c in gcc make perl curl; do
      command -v "$c" >/dev/null || { echo "butuh $c (apt-get tanpa sudo dilewati)" >&2; exit 1; }
    done
  fi
fi

mkdir -p "$SRC"; cd "$SRC"
if [ ! -f "openssl-$VER.tar.gz" ]; then
  curl -fsSLO "https://github.com/openssl/openssl/releases/download/openssl-$VER/openssl-$VER.tar.gz"
  curl -fsSLO "https://github.com/openssl/openssl/releases/download/openssl-$VER/openssl-$VER.tar.gz.sha256"
fi
sha256sum -c "openssl-$VER.tar.gz.sha256"
rm -rf "openssl-$VER"
tar xzf "openssl-$VER.tar.gz"
cd "openssl-$VER"

./Configure --prefix="$PREFIX" --libdir=lib --openssldir="$PREFIX/ssl" \
  enable-tls1_3 shared no-docs

make -j"$JOBS"
$SUDO make install_sw

# Konfigurasi default dibutuhkan subperintah seperti `req` dan `x509`.
if [ ! -f "$PREFIX/ssl/openssl.cnf" ]; then
  mkdir -p "$PREFIX/ssl"
  cp apps/openssl.cnf "$PREFIX/ssl/openssl.cnf"
fi

if [ -n "$SUDO" ] || [ "$(id -u)" -eq 0 ]; then
  echo "$PREFIX/lib" | $SUDO tee /etc/ld.so.conf.d/ossl35.conf >/dev/null
  $SUDO ldconfig
  $SUDO ln -sf "$PREFIX/bin/openssl" /usr/local/bin/ossl35
else
  echo "prefix lokal: $PREFIX (tanpa ldconfig; pakai scripts/env.sh untuk LD_LIBRARY_PATH)"
fi

echo "OpenSSL $VER terpasang di $PREFIX"
