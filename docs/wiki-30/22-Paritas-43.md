# 22. Paritas Go vs Python

Memastikan `merkle_root_hex` identik antara implementasi Python dan Go.

## Alur Ringkas

```mermaid
flowchart LR
    A["Input Lab (WSL2)"] --> B["Validasi & Guard"]
    B --> C["Artefak / Bukti v0.1-lab"]
```

## Rujukan Repositori
- Berkas terkait: `docs/06-merkle-batch-anchoring.md, test/`

## Failure Mode Umum & Mitigasi
- **Risiko:** Drift algoritma diam-diam setelah refaktor salah satu sisi.
- **Mitigasi:** Wajibkan uji paritas lulus setiap kali logika *hashing* diubah.

## Batas Cakupan
Dokumentasi ini merujuk pada snapshot `v0.1-lab` untuk keperluan verifikasi teknis dan bukan klaim sertifikasi produksi.
