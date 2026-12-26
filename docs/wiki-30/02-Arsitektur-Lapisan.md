# 2. Arsitektur 5 Lapisan

Transport TLS 1.3 hybrid, identitas dual-signature, validasi skema pacs.008, penandatanganan HSM, dan anchoring batch.

## Alur Ringkas

```mermaid
flowchart LR
    A["Input Lab (WSL2)"] --> B["Validasi & Guard"]
    B --> C["Artefak / Bukti v0.1-lab"]
```

## Rujukan Repositori
- Berkas terkait: `docs/02-test-matrix.md, servers/, clients/python/client.py`

## Failure Mode Umum & Mitigasi
- **Risiko:** Kebocoran asumsi lintas lapisan (misalnya menganggap transport lulus berarti payload XML sudah valid).
- **Mitigasi:** Audit tiap gerbang secara terpisah sebelum menyatukan *digest* ke *batch root*.

## Batas Cakupan
Dokumentasi ini merujuk pada snapshot `v0.1-lab` untuk keperluan verifikasi teknis dan bukan klaim sertifikasi produksi.
