# 22. Paritas Go vs Python — Validasi Kesamaan merkle_root_hex

**Ringkasan:** Cek kesamaan merkle_root_hex.

## Penjelasan Teknis & Kontrak

Gerbang paritas membandingkan merkle_root_hex yang dihasilkan implementasi Python dan Go atas dataset identik untuk mendeteksi drift algoritma sejak dini.

- **Invarian & Batas:** Invariant utama: paritas lulus hanya jika digest kedua sisi sama persis byte-for-byte.

## Diagram Alur

```mermaid
flowchart LR
    PY["Python Root"] --> EQ{"Identik?"}
    GO["Go Root"] --> EQ
    EQ -->|Ya| PASS["Parity PASS"]
    EQ -->|Tidak| FAIL["Parity FAIL"]
```

## Perintah Verifikasi (Lab)

```bash
ls -la test cmd
```

## Rujukan Repositori & Artefak

- `docs/06-merkle-batch-anchoring.md`
- `test/`

## Failure Mode, Gejala & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Gejala / Risiko** | Perubahan kecil pada padding atau domain tag di satu bahasa merusak verifikasi lintas tim. |
| **Mitigasi praktis** | Jalankan uji paritas setiap kali mengubah skema digest atau pohon Merkle. |

## Batas Cakupan

Dokumentasi ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
