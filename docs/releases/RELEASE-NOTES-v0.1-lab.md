# Release Notes — v0.1-lab

Snapshot laboratorium pengerasan *transport layer* pembayaran berbasis PQC di WSL2 (Ubuntu 24.04).

## Ringkasan Perubahan
- **Guard Lingkungan:** `scripts/env.sh` dengan mekanisme *fail-closed* terhadap prefix `/opt/ossl35` (OpenSSL 3.5 + `liboqs`).
- **Matriks Transport & Identitas:** *fixture* `01`–`04` (`X25519MLKEM768`, *dual-signature* `ML-DSA-65` + `ECDSA P-256`, serta *negative test* wajib *fail-closed*).
- **Skema & Paritas:** validasi ketat ISO 20022 `pacs.008` (termasuk skrip uji negatif `44`) dan paritas `merkle_root_hex` lintas Python/Go.
- **Kontrak Draf:** `contracts/AnchorRegistry.sol` untuk pengujian *testnet* (bukan audit produksi).
- **Dokumentasi & Kebersihan:** pembersihan sisa berkas/referensi *achievements* serta sinkronisasi **28 halaman Wiki** (`01`–`28`, `Home.md`, `_Sidebar.md`) pada `docs/wiki-30/`.

## Batas Kesiapan
Rilis ini adalah pembuktian laboratorium `v0.1-lab`, bukan sertifikasi keamanan atau kesiapan produksi.
