#!/usr/bin/env bash
set -u

echo "== OpenSSL 3.5 Prefix Check (/opt/ossl35) =="
if [ -x /opt/ossl35/bin/openssl ]; then
  LD_LIBRARY_PATH=/opt/ossl35/lib64 /opt/ossl35/bin/openssl version
else
  echo "WARN: /opt/ossl35/bin/openssl tidak ditemukan (cek lingkungan WSL2)."
fi

echo "== Wiki-30 Mirror Check =="
ls -1 docs/wiki-30/[0-9][0-9]-*.md 2>/dev/null | wc -l

echo "== Tracked Secret Check =="
git ls-files | grep -iE '(^|/)\.env$|\.pem$|\.key$|id_rsa' || echo "CLEAN_TRACKED_SECRETS"

echo "== Tag & Branch Check =="
git status -sb
git tag -l v0.1-lab
