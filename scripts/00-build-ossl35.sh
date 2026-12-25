#!/usr/bin/env bash
set -euo pipefail

PREFIX=/opt/ossl35
VER=3.5.0
SRC="$HOME/src"
JOBS="$(nproc)"

grep -qi microsoft /proc/version || echo "peringatan: /proc/version tidak menunjukkan WSL"

sudo apt-get update
sudo apt-get install -y build-essential perl curl pkg-config libssl-dev

mkdir -p "$SRC"; cd "$SRC"
if [ ! -f "openssl-$VER.tar.gz" ]; then
  curl -fsSLO "https://github.com/openssl/openssl/releases/download/openssl-$VER/openssl-$VER.tar.gz"
  curl -fsSLO "https://github.com/openssl/openssl/releases/download/openssl-$VER/openssl-$VER.tar.gz.sha256"
  sha256sum -c "openssl-$VER.tar.gz.sha256"
fi
tar xzf "openssl-$VER.tar.gz"
cd "openssl-$VER"

./Configure --prefix="$PREFIX" --libdir=lib --openssldir="$PREFIX/ssl" \
  enable-tls1_3 shared no-docs

make -j"$JOBS"
sudo make install_sw

echo "$PREFIX/lib" | sudo tee /etc/ld.so.conf.d/ossl35.conf >/dev/null
sudo ldconfig
sudo ln -sf "$PREFIX/bin/openssl" /usr/local/bin/ossl35
