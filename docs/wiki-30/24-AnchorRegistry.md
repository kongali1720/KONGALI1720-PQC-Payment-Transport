# 24. Kontrak AnchorRegistry.sol

Kontrak pencatat komitmen batch (`AnchorRecord`, `BatchAnchored`, `verifyAnchor`).

## Alur Ringkas

```mermaid
flowchart LR
    A["Input Lab (WSL2)"] --> B["Validasi & Guard"]
    B --> C["Artefak / Bukti v0.1-lab"]
```

## Rujukan Repositori
- Berkas terkait: `contracts/AnchorRegistry.sol`

## Failure Mode Umum & Mitigasi
- **Risiko:** Penimpaan *root* yang sudah di-anchor atau *event* tidak terindeks.
- **Mitigasi:** Terapkan *immutability* per *batchId* dan uji *event* di Foundry.

## Batas Cakupan
Dokumentasi ini merujuk pada snapshot `v0.1-lab` untuk keperluan verifikasi teknis dan bukan klaim sertifikasi produksi.
