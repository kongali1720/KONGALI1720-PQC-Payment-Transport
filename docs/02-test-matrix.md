# Test Matrix & Kriteria Lulus/Gagal

Runner: `scripts/20-run-matrix.sh` (`make matrix`). Tiap fixture dijalankan
sebagai `openssl s_server` sungguhan di port lokal, lalu diuji dengan klien
OpenSSL (forced + `ALLOW_FALLBACK=1`), Go (forced), dan Python (`--pin-hybrid`).

| ID | Fixture | Grup server | Cert (SNI `localhost`) | Ekspektasi | Tag Audit |
|---|---|---|---|---|---|
| M-01 | `01-hybrid-only` | `X25519MLKEM768` | ECDSA P-256 | PASS, exit 0 | `transport=hybrid` |
| M-02 | `02-campuran` | `X25519MLKEM768:X25519` | ECDSA P-256 | PASS, exit 0 | `transport=hybrid` |
| M-03 | `03-klasik-only` | `X25519` | ECDSA P-256 | forced exit 20; fallback exit 10 | `transport=classic harvest-risk=yes` |
| M-04 | `04-cert-pqc-grup-klasik` | `X25519` | ML-DSA-65 | forced exit 20; fallback exit 10 | `transport=classic auth=hybrid harvest-risk=yes` |

## Kode keluar

| Kode | Arti |
|---|---|
| 0 | `transport=hybrid` (lulus) |
| 10 | `transport=classic`, ditandai `harvest-risk=yes` (downgrade, hanya bila fallback diizinkan) |
| 20 | handshake gagal (fail-closed) |
| 21 | hasil tidak bisa diklasifikasi |
| 24 | timeout |
| 26 | toolchain tanpa dukungan hybrid (OpenSSL < 3.5) |
| 30 | verifikasi sertifikat gagal |

## Batasan yang diketahui

- **Go 1.27+** tidak mengirim ML-DSA di `signature_algorithms_cert`
  ([go.dev/issue/82536](https://go.dev/issue/82536)). Fixture 01/02 memilih
  leaf ML-DSA-65 lewat SNI `pqc.localhost`; Go diuji dengan SNI `localhost`
  (leaf ECDSA) sehingga `auth=classic` sementara `transport=hybrid`. Untuk
  `auth=hybrid` di Go, pakai build Go yang masih mengirim ML-DSA di
  `signature_algorithms_cert`.
- **Python** tidak punya API `supported_groups`; pinning grup dilakukan lewat
  `OPENSSL_CONF=scripts/pqc-hybrid-only.cnf` (`--pin-hybrid`). Modul `ssl`
  juga tidak mengekspos grup hasil negosiasi, jadi klien hanya melaporkan
  `negotiated_group` saat pin aktif dan `result=unknown` (exit 21) tanpa pin.
- **TLS 1.3 saja** di semua fixture; tidak ada code path TLS 1.2.

## Menjalankan

```bash
make verify      # OpenSSL 3.5 + X25519MLKEM768
make certs       # pki/ca, pki/leaf
make matrix      # 30 pemeriksaan, log di logs/matrix-<stamp>.log
```
