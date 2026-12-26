# 17. Canonical Digest

Serialisasi deterministik SHA-256 agar *whitespace* atau urutan atribut tidak mengubah *hash*.

## Alur Ringkas

```mermaid
flowchart LR
    A["Input Lab (WSL2)"] --> B["Validasi & Guard"]
    B --> C["Artefak / Bukti v0.1-lab"]
```

## Rujukan Repositori
- Berkas terkait: `docs/06-merkle-batch-anchoring.md`

## Failure Mode Umum & Mitigasi
- **Risiko:** *Digest* berbeda antar-bahasa akibat perbedaan *formatting*.
- **Mitigasi:** Kunci skema kanonisasi dan uji vektor tetap lintas *runtime*.

## Batas Cakupan
Dokumentasi ini merujuk pada snapshot `v0.1-lab` untuk keperluan verifikasi teknis dan bukan klaim sertifikasi produksi.
