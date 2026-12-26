# 4. Build OpenSSL 3.5 & liboqs

Kompilasi OpenSSL 3.5 dan `liboqs` ke `/opt/ossl35` tanpa menimpa paket OpenSSL bawaan OS.

## Alur Ringkas

```mermaid
flowchart LR
    A["Input Lab (WSL2)"] --> B["Validasi & Guard"]
    B --> C["Artefak / Bukti v0.1-lab"]
```

## Rujukan Repositori
- Berkas terkait: `scripts/00-build-ossl35.sh, scripts/env.sh`

## Failure Mode Umum & Mitigasi
- **Risiko:** Bentrok `LD_LIBRARY_PATH` atau modul provider tidak termuat.
- **Mitigasi:** Set `OPENSSL_MODULES` eksplisit dan hentikan eksekusi bila `/opt/ossl35/bin/openssl` tidak *executable*.

## Batas Cakupan
Dokumentasi ini merujuk pada snapshot `v0.1-lab` untuk keperluan verifikasi teknis dan bukan klaim sertifikasi produksi.
