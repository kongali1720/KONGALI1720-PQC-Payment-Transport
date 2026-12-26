# 7. Fixture 01 Hybrid-Only

Baseline wajib TLS 1.3 hybrid (`transport=hybrid`) untuk memastikan jalur PQC lulus konsisten.

## Alur Ringkas

```mermaid
flowchart LR
    A["Input Lab (WSL2)"] --> B["Validasi & Guard"]
    B --> C["Artefak / Bukti v0.1-lab"]
```

## Rujukan Repositori
- Berkas terkait: `servers/fixtures/01-hybrid-only.sh`

## Failure Mode Umum & Mitigasi
- **Risiko:** Modul provider PQC hilang sehingga *script* mengembalikan *exit code* ambigu.
- **Mitigasi:** Wajibkan `scripts/env.sh` lolos sebelum menjalankan *fixture*.

## Batas Cakupan
Dokumentasi ini merujuk pada snapshot `v0.1-lab` untuk keperluan verifikasi teknis dan bukan klaim sertifikasi produksi.
