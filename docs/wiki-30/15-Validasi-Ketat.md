# 15. Validasi UETR & ISO 4217

Pengecekan format UUIDv4 UETR, kode mata uang ISO 4217, dan nominal lebih besar dari 0.

## Alur Ringkas

```mermaid
flowchart LR
    A["Input Lab (WSL2)"] --> B["Validasi & Guard"]
    B --> C["Artefak / Bukti v0.1-lab"]
```

## Rujukan Repositori
- Berkas terkait: `scripts/44-test-pacs008-negative.py`

## Failure Mode Umum & Mitigasi
- **Risiko:** Duplikasi `UETR` atau nilai negatif/nol lolos ke antrean *batch*.
- **Mitigasi:** Tolak payload di gerbang *ingest* sebelum masuk perhitungan *leaf*.

## Batas Cakupan
Dokumentasi ini merujuk pada snapshot `v0.1-lab` untuk keperluan verifikasi teknis dan bukan klaim sertifikasi produksi.
