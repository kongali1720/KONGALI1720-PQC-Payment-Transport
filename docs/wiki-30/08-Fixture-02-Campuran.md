# 8. Fixture 02 Campuran

Skenario transisi dan negosiasi grup campuran dengan batas *fallback* yang dikontrol.

## Alur Ringkas

```mermaid
flowchart LR
    A["Input Lab (WSL2)"] --> B["Validasi & Guard"]
    B --> C["Artefak / Bukti v0.1-lab"]
```

## Rujukan Repositori
- Berkas terkait: `servers/fixtures/02-campuran.sh`

## Failure Mode Umum & Mitigasi
- **Risiko:** *Fallback* terbuka ke jalur yang tidak diaudit.
- **Mitigasi:** Batasi daftar kandidat hanya pada profil yang disetujui untuk fase transisi.

## Batas Cakupan
Dokumentasi ini merujuk pada snapshot `v0.1-lab` untuk keperluan verifikasi teknis dan bukan klaim sertifikasi produksi.
