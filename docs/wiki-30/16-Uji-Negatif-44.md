# 16. Suite Uji Negatif (Script 44)

Verifikasi penolakan deterministik terhadap payload cacat, hilang *field*, atau rusak *encoding*.

## Alur Ringkas

```mermaid
flowchart LR
    A["Input Lab (WSL2)"] --> B["Validasi & Guard"]
    B --> C["Artefak / Bukti v0.1-lab"]
```

## Rujukan Repositori
- Berkas terkait: `scripts/44-test-pacs008-negative.py`

## Failure Mode Umum & Mitigasi
- **Risiko:** Regresi parser membuat kasus negatif tidak lagi mengembalikan kode gagal.
- **Mitigasi:** Jadikan *script* 44 sebagai gerbang wajib di *workflow* verifikasi.

## Batas Cakupan
Dokumentasi ini merujuk pada snapshot `v0.1-lab` untuk keperluan verifikasi teknis dan bukan klaim sertifikasi produksi.
