# 24. Kontrak AnchorRegistry.sol — Skema Komitmen & Verifikasi

**Ringkasan:** AnchorRecord, BatchAnchored, verifyAnchor.

## Penjelasan Teknis

Menjelaskan draf smart contract AnchorRegistry.sol untuk mencatat komitmen batch (AnchorRecord), memancarkan event BatchAnchored, dan menyediakan fungsi verifyAnchor di jaringan uji.

## Diagram Alur

```mermaid
flowchart LR
    OP["Authorized Anchor"] --> REG["AnchorRegistry.sol"] --> EV["BatchAnchored Event"]
```

## Rujukan Repositori & Artefak

- `contracts/AnchorRegistry.sol`

## Failure Mode & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Risiko utama** | BatchId yang sama di-anchor ulang sehingga menimpa komitmen lama. |
| **Mitigasi praktis** | Pertahankan guard immutability per batchId dan uji revert di Foundry. |

## Batas Cakupan

Dokumen ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
