# 18. Merkle Batching — Struktur Pohon, Padding & Inclusion Proof

**Ringkasan:** Pohon Merkle & inclusion proof.

## Penjelasan Teknis & Kontrak

Mengagregasi digest transaksi menjadi satu Merkle root per batch sehingga auditor dapat memverifikasi keanggotaan transaksi melalui inclusion proof berukuran logaritmik.

- **Invarian & Batas:** Invariant utama: aturan penanganan jumlah leaf ganjil dan urutan sibling harus identik di seluruh verifier.

## Diagram Alur

```mermaid
flowchart TD
    L1["Leaf 0"] --> P0["H(L0||L1)"]
    L2["Leaf 1"] --> P0
    L3["Leaf 2"] --> P1["H(L2||L2)"]
    P0 --> ROOT["Merkle Root"]
    P1 --> ROOT
```

## Perintah Verifikasi (Lab)

```bash
sed -n '1,120p' docs/06-merkle-batch-anchoring.md
```

## Rujukan Repositori & Artefak

- `docs/06-merkle-batch-anchoring.md`

## Failure Mode, Gejala & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Gejala / Risiko** | Duplikasi leaf terakhir berbeda antar-implementasi sehingga root tidak cocok. |
| **Mitigasi praktis** | Uji kasus 0, 1, 2, 3, 4, dan N leaf pada suite verifikasi. |

## Batas Cakupan

Dokumentasi ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
