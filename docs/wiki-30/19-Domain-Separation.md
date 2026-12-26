# 19. Domain Separation SHA-256

Prefix domain terpisah (`evm-testnet`, `btc-testnet`, `fabric-audit`) agar bukti tidak lintas konteks.

## Alur Ringkas

```mermaid
flowchart LR
    A["Input Lab (WSL2)"] --> B["Validasi & Guard"]
    B --> C["Artefak / Bukti v0.1-lab"]
```

## Rujukan Repositori
- Berkas terkait: `docs/06-merkle-batch-anchoring.md`

## Failure Mode Umum & Mitigasi
- **Risiko:** Bukti dari satu jaringan dipakai ulang di konteks lain.
- **Mitigasi:** Sertakan *domain tag* sebelum komputasi *leaf* dan *node*.

## Batas Cakupan
Dokumentasi ini merujuk pada snapshot `v0.1-lab` untuk keperluan verifikasi teknis dan bukan klaim sertifikasi produksi.
