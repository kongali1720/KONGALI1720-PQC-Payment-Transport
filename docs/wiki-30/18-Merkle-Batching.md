# 18. Merkle Batching — Struktur Pohon & Inclusion Proof

**Ringkasan:** Pohon Merkle & inclusion proof.

## Penjelasan Teknis

Menggabungkan digest transaksi menjadi satu Merkle root per batch sehingga verifikator dapat membuktikan keanggotaan transaksi (inclusion proof) tanpa membuka seluruh isi batch.

## Diagram Alur

```mermaid
flowchart TD
    L1["Leaf 1"] --> N1["Hash(L1||L2)"]
    L2["Leaf 2"] --> N1
    L3["Leaf 3"] --> N2["Hash(L3||L3)"]
    N1 --> R["Merkle Root"]
    N2 --> R
```

## Rujukan Repositori & Artefak

- `docs/06-merkle-batch-anchoring.md`

## Failure Mode & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Risiko utama** | Jumlah leaf ganjil memicu aturan duplikasi berbeda antar-implementasi. |
| **Mitigasi praktis** | Dokumentasikan dan uji kasus 0, 1, 2, 3, dan N leaf secara eksplisit. |

## Batas Cakupan

Dokumen ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
