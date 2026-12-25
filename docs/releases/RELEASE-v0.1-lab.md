# KONGALI1720-PQC-Payment-Transport — Release `v0.1-lab`

**Tanggal Snapshot:** 2026-12-26  
**Cabang Rujukan:** `main` (sinkron dengan `origin/main`)  
**Scope:** Laboratorium & *harness* verifikasi di WSL2 (Ubuntu 24.04) — **bukan** sertifikasi skema atau kesiapan produksi.

## Komponen Utama
- **Transport TLS 1.3 Hybrid:** Prefix terisolasi `/opt/ossl35` dengan `liboqs` untuk negosiasi `X25519MLKEM768`.
- **Dual-Signature & Fixture `01`–`04`:** Pemodelan `ML-DSA-65` + `ECDSA P-256`; `04-cert-pqc-grup-klasik` diwajibkan *fail-closed*.
- **Validator ISO 20022 `pacs.008`:** Validasi ketat + *suite* uji negatif (`scripts/44-test-pacs008-negative.py`).
- **Paritas Merkle Python & Go:** *Canonical digest*, *domain separation* SHA-256, dan verifikasi *batch root*.
- **Anchoring Testnet:** Draf kontrak `AnchorRegistry.sol` untuk pengujian komitmen di *testnet*.

## Dokumentasi, Tata Kelola & Hygiene
- **Wiki 30 Halaman & Mirror:** `Home.md`, `_Sidebar.md`, dan cerminan di `docs/wiki-30/` dengan `assets/PQC-image.jpeg` di bagian bawah.
- **Discussions Q&A:** Thread `#9` dan `#10` berstatus terjawab (`isAnswered=true`).
- **CI & Audit:** `.github/workflows/verify-pqc-lab.yml`, `scripts/90-preflight-audit.sh`, `SECURITY.md`, template Issue/PR, `docs/AUDIT-CHECKLIST-v0.1-lab.md`, serta `docs/EXECUTIVE-SUMMARY-v0.1-lab.md`.
