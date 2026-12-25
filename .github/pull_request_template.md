## Ringkasan Perubahan
- Komponen: `clients/` | `scripts/` | `servers/fixtures/` | `contracts/` | `docs/wiki-30/` | `.github/`
- Scope: Laboratorium WSL2 (`v0.1-lab`), bukan klaim sertifikasi produksi.

## Verifikasi
- [ ] `scripts/90-preflight-audit.sh` dijalankan tanpa error kritis.
- [ ] Uji negatif `pacs.008` (`scripts/44-test-pacs008-negative.py`) & Merkle self-test lulus.
- [ ] Tidak ada rahasia (`.env`, `PRIVATE_KEY`, `SEPOLIA_RPC_URL` privat, `.pem`) di *diff*.
- [ ] *Mirror* `docs/wiki-30/` dan posisi visual `PQC-image.jpeg` (di bawah) tetap konsisten.
