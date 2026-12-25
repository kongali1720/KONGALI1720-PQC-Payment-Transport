#!/usr/bin/env bash
# KONGALI1720 — preflight audit lokal (bukan gate build).
set -u

cd "$(dirname "$0")/.." || exit 1

echo "== OpenSSL 3.5 Prefix Check =="
# shellcheck source-path=SCRIPTDIR
# shellcheck source=env.sh
if . scripts/env.sh 2>/dev/null; then
  echo "prefix: $OSSL_PREFIX"
  "$OSSL" version
else
  echo "WARN: OpenSSL 3.5 tidak ditemukan di /opt/ossl35 maupun \$HOME/ossl35."
fi

echo "== Wiki-30 Mirror Check =="
find docs/wiki-30 -maxdepth 1 -name "[0-9][0-9]-*.md" 2>/dev/null | wc -l

echo "== Tracked Secret Check =="
git ls-files | grep -iE '(^|/)\.env$|\.pem$|\.key$|id_rsa' || echo "CLEAN_TRACKED_SECRETS"

echo "== Tag & Branch Check =="
git status -sb
git tag -l v0.1-lab
