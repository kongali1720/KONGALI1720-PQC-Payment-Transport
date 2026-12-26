# 20. Python Merkle Verifier

Implementasi referensi pembangunan pohon Merkle dan *self-test inclusion proof* di Python.

## Alur Ringkas

```mermaid
flowchart LR
    A["Input Lab (WSL2)"] --> B["Validasi & Guard"]
    B --> C["Artefak / Bukti v0.1-lab"]
```

## Rujukan Repositori
- Berkas terkait: `docs/06-merkle-batch-anchoring.md`

## Failure Mode Umum & Mitigasi
- **Risiko:** Inkonsistensi endianness atau tipe *hex* (`0x` vs lowercase).
- **Mitigasi:** Normalisasi ke *lowercase hex* tanpa prefix saat komparasi internal.

## Batas Cakupan
Dokumentasi ini merujuk pada snapshot `v0.1-lab` untuk keperluan verifikasi teknis dan bukan klaim sertifikasi produksi.
