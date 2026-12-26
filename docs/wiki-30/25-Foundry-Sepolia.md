# 25. Foundry Test & Deploy — forge test & Alur Uji Sepolia

**Ringkasan:** forge test, script 50 deploy Sepolia.

## Penjelasan Teknis

Alur pengujian unit (forge test), simulasi gas/revert, dan deployment draf ke Sepolia sebelum menautkan alamat kontrak ke dokumentasi verifikasi.

## Diagram Alur

```mermaid
flowchart LR
    T["forge test"] --> SIM["Dry-Run / Simulate"] --> DEP["Sepolia Draft Deploy"]
```

## Rujukan Repositori & Artefak

- `foundry.toml`
- `contracts/`

## Failure Mode & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Risiko utama** | Deploy salah jaringan atau salah parameter akibat env tidak dicek. |
| **Mitigasi praktis** | Verifikasi chainId, saldo uji, dan artefak broadcast sebelum mencatat alamat. |

## Batas Cakupan

Dokumen ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
