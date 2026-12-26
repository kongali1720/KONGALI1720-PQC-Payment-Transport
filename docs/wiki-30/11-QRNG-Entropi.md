# 11. Desain Entropi QRNG

Pemeriksaan kesehatan entropi (RCT/APT) dan *seeding* DRBG pada simulasi laboratorium.

## Alur Ringkas

```mermaid
flowchart LR
    A["Input Lab (WSL2)"] --> B["Validasi & Guard"]
    B --> C["Artefak / Bukti v0.1-lab"]
```

## Rujukan Repositori
- Berkas terkait: `docs/03-qrng-hsm-signing-threat-model.md`

## Failure Mode Umum & Mitigasi
- **Risiko:** Sumber acak lemah atau gagal *health check* tetap dipakai.
- **Mitigasi:** Gagalkan inisialisasi kunci bila *health check* entropi tidak memenuhi ambang.

## Batas Cakupan
Dokumentasi ini merujuk pada snapshot `v0.1-lab` untuk keperluan verifikasi teknis dan bukan klaim sertifikasi produksi.
