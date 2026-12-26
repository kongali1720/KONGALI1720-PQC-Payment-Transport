# 18. Merkle Batching

Pengelompokan transaksi menjadi *batch root* dan pembuatan *inclusion proof*.

## Alur Ringkas

```mermaid
flowchart LR
    A["Input Lab (WSL2)"] --> B["Validasi & Guard"]
    B --> C["Artefak / Bukti v0.1-lab"]
```

## Rujukan Repositori
- Berkas terkait: `docs/06-merkle-batch-anchoring.md`

## Failure Mode Umum & Mitigasi
- **Risiko:** Ambiguitas jumlah *leaf* ganjil saat duplikasi node terakhir.
- **Mitigasi:** Dokumentasikan aturan *padding*/duplikasi secara eksplisit di spesifikasi.

## Batas Cakupan
Dokumentasi ini merujuk pada snapshot `v0.1-lab` untuk keperluan verifikasi teknis dan bukan klaim sertifikasi produksi.
