# Ringkasan Eksekutif — KONGALI1720-PQC-Payment-Transport (`v0.1-lab`)

**Repositori:** `kongali1720/KONGALI1720-PQC-Payment-Transport`  
**Status Rilis:** Snapshot laboratorium `v0.1-lab` (sinkron dengan `origin/main`)  
**Batas Scope:** Lingkungan riset & verifikasi WSL2 (Ubuntu 24.04) — **bukan** sertifikasi skema atau kesiapan produksi.

## 1. Tujuan & Masalah yang Diuji
Jalur pembayaran lintas batas menghadapi risiko *harvest-now, decrypt-later* (HNDL) serta inkonsistensi validasi antara *transport*, payload pesan, dan pencatatan bukti batch. Repositori ini menyediakan *harness* terukur untuk menguji ketahanan lapisan tersebut secara terpisah.

## 2. Arsitektur Verifikasi Inti
- **Transport Hybrid:** OpenSSL 3.5 terisolasi di `/opt/ossl35` dengan `liboqs` untuk negosiasi `X25519MLKEM768`.
- **Identitas & Kebijakan:** Pemodelan *dual-signature* (`ML-DSA-65` + `ECDSA P-256`) dan matriks *fixture* `01`–`04`, dengan `04-cert-pqc-grup-klasik` diwajibkan *fail-closed*.
- **Validasi Skema:** Penegakan ketat ISO 20022 `pacs.008` (UETR, ISO 4217, nominal) beserta *suite* uji negatif (`scripts/44-test-pacs008-negative.py`).
- **Paritas Bukti:** *Canonical digest*, *domain separation* SHA-256, dan verifikasi paritas *Merkle batch root* antara Python dan Go.
- **Anchoring Testnet:** Draf kontrak `AnchorRegistry.sol` untuk pengujian komitmen *batch root* di *testnet*.

## 3. Tata Kelola, Dokumentasi & Kesiapan Audit
- **Wiki & Mirror:** 30 halaman dokumentasi terstruktur (`Home.md`, `_Sidebar.md`, dan cerminan di `docs/wiki-30/`), dengan `assets/PQC-image.jpeg` ditempatkan di bagian bawah.
- **Q&A & Traceability:** Diskusi teknis `#9` dan `#10` berstatus terjawab (`isAnswered=true`).
- **CI & Hygiene:** Workflow `.github/workflows/verify-pqc-lab.yml`, skrip `scripts/90-preflight-audit.sh`, `SECURITY.md`, template Issue/PR, serta pemisahan ketat rahasia/RPC.

## 4. Rekomendasi Tindak Lanjut (Komite Risiko & Mitra)
1. **Fase 1 (Lab):** Pertahankan *blocking gate* pada *fixture* negatif dan paritas Python/Go di setiap PR.
2. **Fase 2 (Testnet & HSM):** Validasi *key ceremony*, rotasi kredensial, dan *event* `AnchorRegistry.sol` pada skenario beban terkontrol.
3. **Fase 3 (Kesiapan Eksternal):** Lakukan audit independen dan tinjauan kepatuhan sebelum membuka *pilot* terbatas.
