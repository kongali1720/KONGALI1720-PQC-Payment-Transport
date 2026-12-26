# 12. Batas Kunci HSM

Isolasi *private key* dan kebijakan rotasi terjadwal; membedakan *mock* lab dari modul FIPS/HSM.

## Alur Ringkas

```mermaid
flowchart LR
    A["Input Lab (WSL2)"] --> B["Validasi & Guard"]
    B --> C["Artefak / Bukti v0.1-lab"]
```

## Rujukan Repositori
- Berkas terkait: `docs/03-qrng-hsm-signing-threat-model.md, SECURITY.md`

## Failure Mode Umum & Mitigasi
- **Risiko:** Kunci uji terbawa ke repositori atau skrip otomasi.
- **Mitigasi:** Simpan kunci di luar *tree* Git dan gunakan *ephemeral test certs*.

## Batas Cakupan
Dokumentasi ini merujuk pada snapshot `v0.1-lab` untuk keperluan verifikasi teknis dan bukan klaim sertifikasi produksi.
