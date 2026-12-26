# 22. Paritas Go vs Python — Validasi Kesamaan merkle_root_hex

**Ringkasan:** Cek kesamaan merkle_root_hex.

## Penjelasan Teknis

Gerbang paritas yang membandingkan merkle_root_hex hasil Python dan Go atas input yang sama. Selisih sekecil apa pun menandakan drift spesifikasi atau bug serialisasi.

## Diagram Alur

```mermaid
flowchart LR
    PY["Python Root"] --> CMP{"Equal?"}
    GO["Go Root"] --> CMP
    CMP -->|Yes| OK["Parity PASS"]
    CMP -->|No| FAIL["Parity FAIL"]
```

## Rujukan Repositori & Artefak

- `docs/06-merkle-batch-anchoring.md`
- `test/`

## Failure Mode & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Risiko utama** | Perubahan kecil di salah satu bahasa merusak kompatibilitas lintas-tim. |
| **Mitigasi praktis** | Jalankan uji paritas setiap kali mengubah skema digest atau domain tag. |

## Batas Cakupan

Dokumen ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
