# 1. Gambaran Umum KONGALI1720

TLS 1.3 hybrid X25519MLKEM768, dual-signature, ISO 20022 pacs.008, paritas Merkle, dan draf AnchorRegistry.

## Alur Ringkas

```mermaid
flowchart LR
    A["Input Lab (WSL2)"] --> B["Validasi & Guard"]
    B --> C["Artefak / Bukti v0.1-lab"]
```

## Rujukan Repositori
- Berkas terkait: `scripts/env.sh, scripts/20-run-matrix.sh, docs/EXECUTIVE-SUMMARY-v0.1-lab.md`

## Failure Mode Umum & Mitigasi
- **Risiko:** Downgrade diam-diam ke sesi klasik atau salah tafsir hasil lab sebagai sertifikasi produksi.
- **Mitigasi:** Pisahkan artefak lab (`v0.1-lab`) dari rilis produksi dan wajibkan *fail-closed* saat *prefix* tidak tersedia.

## Batas Cakupan
Dokumentasi ini merujuk pada snapshot `v0.1-lab` untuk keperluan verifikasi teknis dan bukan klaim sertifikasi produksi.
