#!/usr/bin/env bash
# KONGALI1720 — runner test matrix M-01..M-04.
#
# Untuk tiap fixture: nyalakan server s_server di port lokal, tunggu listen,
# lalu jalankan klien OpenSSL (forced + fallback), Go (forced), dan Python
# (pinned). Hasil dinilai terhadap ekspektasi; runner keluar non-nol kalau ada
# satu saja yang meleset.
#
# Pemakaian: scripts/20-run-matrix.sh [--keep-going]
set -uo pipefail
cd "$(dirname "$0")/.." || exit 1
# shellcheck source-path=SCRIPTDIR
# shellcheck source=env.sh
. scripts/env.sh

STAMP="$(date +%Y%m%dT%H%M%S)"
OUT="logs/matrix-$STAMP.log"
mkdir -p logs
: > "$OUT"

PASS=0
FAIL=0
PIDS=()

log() { printf '%s\n' "$*" | tee -a "$OUT"; }

cleanup() {
  local p
  for p in "${PIDS[@]:-}"; do
    [ -n "$p" ] && kill "$p" 2>/dev/null || true
  done
}
trap cleanup EXIT

free_port() {
  python3 - "$1" <<'PY'
import socket, sys
start = int(sys.argv[1])
for p in range(start, start + 200):
    s = socket.socket()
    try:
        s.bind(("127.0.0.1", p))
    except OSError:
        continue
    finally:
        s.close()
    print(p)
    break
else:
    sys.exit(1)
PY
}

wait_listen() {
  local port="$1" try=0
  while [ "$try" -lt 50 ]; do
    try=$((try + 1))
    if (exec 3<>"/dev/tcp/127.0.0.1/$port") 2>/dev/null; then
      exec 3>&- 2>/dev/null || true
      return 0
    fi
    sleep 0.1
  done
  return 1
}

# cek <label> <yang diharapkan> <yang didapat>
check() {
  local label="$1" want="$2" got="$3"
  if [ "$want" = "$got" ]; then
    log "   PASS  $label (harap $want)"
    PASS=$((PASS + 1))
  else
    log "   FAIL  $label (harap $want, dapat $got)"
    FAIL=$((FAIL + 1))
  fi
}

# run_client <label> <expected_rc> <expected_kv...> -- <cmd...>
run_client() {
  local label="$1" want_rc="$2"; shift 2
  local -a expect=()
  while [ "$#" -gt 0 ] && [ "$1" != "--" ]; do
    expect+=("$1"); shift
  done
  shift # buang --
  local tmp rc kv ok
  tmp="$(mktemp)"
  "$@" > "$tmp" 2>&1
  rc=$?
  {
    echo "   -- $label (rc=$rc)"
    sed 's/^/      /' "$tmp"
  } >> "$OUT"
  check "$label rc" "$want_rc" "$rc"
  for kv in "${expect[@]}"; do
    ok=no
    if grep -qxF "$kv" "$tmp"; then ok=yes; fi
    check "$label $kv" yes "$ok"
  done
  rm -f "$tmp"
}

# Pastikan sertifikat ada dan rantainya valid.
if [ ! -f pki/ca/bundle.crt ] || [ ! -f pki/leaf/mldsa65.crt ]; then
  log "pki/ belum lengkap — jalankan: make certs"
  exit 2
fi

# Bangun klien Go sekali.
GO_BIN="clients/go/kongali1720-client"
if (cd clients/go && go build -o kongali1720-client .); then
  log "go client: $GO_BIN"
else
  log "GAGAL membangun klien Go"
  exit 2
fi

log "== KONGALI1720 matrix $STAMP =="
log "openssl: $("$OSSL" version)"
log "go:      $(go version)"
log "python:  $(python3 --version 2>&1)"

BASE=4711

# ---------------------------------------------------------------------------
# M-01 hybrid-only: klien hybrid-forced harus lulus tanpa fallback.
# ---------------------------------------------------------------------------
PORT="$(free_port "$BASE")"; BASE=$((PORT + 1))
log ""
log "-- M-01 hybrid-only  port=$PORT"
bash servers/fixtures/01-hybrid-only.sh "$PORT" 20 >>"$OUT" 2>&1 &
PIDS+=("$!")
wait_listen "$PORT" || { log "   FAIL  server tidak listen"; FAIL=$((FAIL + 1)); }
run_client "openssl forced" 0 "transport=hybrid" -- \
  bash clients/openssl/client.sh 127.0.0.1 "$PORT" localhost
run_client "openssl fallback" 0 "transport=hybrid" -- \
  env ALLOW_FALLBACK=1 bash clients/openssl/client.sh 127.0.0.1 "$PORT" localhost
run_client "go forced" 0 "transport=hybrid" -- \
  "$GO_BIN" -host 127.0.0.1 -port "$PORT" -sni localhost -ca pki/ca -timeout 6s
run_client "python pinned" 0 "transport=hybrid" -- \
  python3 clients/python/client.py 127.0.0.1 "$PORT" --sni localhost --ca pki/ca/bundle.crt --pin-hybrid

# ---------------------------------------------------------------------------
# M-02 campuran: hybrid tetap terpilih walau server juga menawarkan X25519.
# ---------------------------------------------------------------------------
PORT="$(free_port "$BASE")"; BASE=$((PORT + 1))
log ""
log "-- M-02 campuran  port=$PORT"
bash servers/fixtures/02-campuran.sh "$PORT" 20 >>"$OUT" 2>&1 &
PIDS+=("$!")
wait_listen "$PORT" || { log "   FAIL  server tidak listen"; FAIL=$((FAIL + 1)); }
run_client "openssl forced" 0 "transport=hybrid" -- \
  bash clients/openssl/client.sh 127.0.0.1 "$PORT" localhost
run_client "openssl fallback" 0 "transport=hybrid" -- \
  env ALLOW_FALLBACK=1 bash clients/openssl/client.sh 127.0.0.1 "$PORT" localhost
run_client "go forced" 0 "transport=hybrid" -- \
  "$GO_BIN" -host 127.0.0.1 -port "$PORT" -sni localhost -ca pki/ca -timeout 6s
run_client "python pinned" 0 "transport=hybrid" -- \
  python3 clients/python/client.py 127.0.0.1 "$PORT" --sni localhost --ca pki/ca/bundle.crt --pin-hybrid

# ---------------------------------------------------------------------------
# M-03 klasik-only: forced wajib gagal (fail-closed); fallback boleh turun
# tetapi harus ditandai harvest-risk=yes.
# ---------------------------------------------------------------------------
PORT="$(free_port "$BASE")"; BASE=$((PORT + 1))
log ""
log "-- M-03 klasik-only  port=$PORT"
bash servers/fixtures/03-klasik-only.sh "$PORT" 20 >>"$OUT" 2>&1 &
PIDS+=("$!")
wait_listen "$PORT" || { log "   FAIL  server tidak listen"; FAIL=$((FAIL + 1)); }
run_client "openssl forced" 20 -- \
  bash clients/openssl/client.sh 127.0.0.1 "$PORT" localhost
# SNI localhost → fixture 03 menyajikan cert ECDSA (auth=classic).
run_client "openssl fallback" 10 "transport=classic" "auth=classic" "harvest-risk=yes" -- \
  env ALLOW_FALLBACK=1 bash clients/openssl/client.sh 127.0.0.1 "$PORT" localhost
run_client "go forced" 20 -- \
  "$GO_BIN" -host 127.0.0.1 -port "$PORT" -sni localhost -ca pki/ca -timeout 6s
run_client "python pinned" 20 -- \
  python3 clients/python/client.py 127.0.0.1 "$PORT" --sni localhost --ca pki/ca/bundle.crt --pin-hybrid

# ---------------------------------------------------------------------------
# M-04 cert PQC + grup klasik: otentikasi hybrid tidak menyelamatkan transport
# klasik. Forced wajib gagal; fallback turun dan tetap harvest-risk=yes.
# ---------------------------------------------------------------------------
PORT="$(free_port "$BASE")"; BASE=$((PORT + 1))
log ""
log "-- M-04 cert-pqc-grup-klasik  port=$PORT"
bash servers/fixtures/04-cert-pqc-grup-klasik.sh "$PORT" 20 >>"$OUT" 2>&1 &
PIDS+=("$!")
wait_listen "$PORT" || { log "   FAIL  server tidak listen"; FAIL=$((FAIL + 1)); }
run_client "openssl forced" 20 -- \
  bash clients/openssl/client.sh 127.0.0.1 "$PORT" localhost
run_client "openssl fallback" 10 "transport=classic" "auth=hybrid" "harvest-risk=yes" -- \
  env ALLOW_FALLBACK=1 bash clients/openssl/client.sh 127.0.0.1 "$PORT" localhost
run_client "go forced" 20 -- \
  "$GO_BIN" -host 127.0.0.1 -port "$PORT" -sni localhost -ca pki/ca -timeout 6s
run_client "python pinned" 20 -- \
  python3 clients/python/client.py 127.0.0.1 "$PORT" --sni localhost --ca pki/ca/bundle.crt --pin-hybrid

# ---------------------------------------------------------------------------
log ""
log "== ringkasan: $PASS lulus, $FAIL gagal =="
log "log: $OUT"
[ "$FAIL" -eq 0 ]
