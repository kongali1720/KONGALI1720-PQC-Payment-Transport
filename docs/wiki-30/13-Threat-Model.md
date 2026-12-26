# 13. Threat Model PQC

Pemetaan ancaman HNDL, *downgrade*, *stall* koneksi, dan *replay* pada jalur pembayaran.

## Alur Ringkas

```mermaid
flowchart LR
    A["Input Lab (WSL2)"] --> B["Validasi & Guard"]
    B --> C["Artefak / Bukti v0.1-lab"]
```

## Rujukan Repositori
- Berkas terkait: `docs/03-qrng-hsm-signing-threat-model.md`

## Failure Mode Umum & Mitigasi
- **Risiko:** Fokus hanya pada kriptografi sambil mengabaikan *timeout* dan *replay* sesi.
- **Mitigasi:** Kombinasikan *freshness nonce*, *policy pinning*, dan *fail-closed*.

## Batas Cakupan
Dokumentasi ini merujuk pada snapshot `v0.1-lab` untuk keperluan verifikasi teknis dan bukan klaim sertifikasi produksi.
