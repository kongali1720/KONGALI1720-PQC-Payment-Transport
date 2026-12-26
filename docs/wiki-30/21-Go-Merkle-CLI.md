# 21. Go cmd/merkle-anchor

CLI Go (`crypto/sha256`) untuk menghitung dan memverifikasi *batch root* secara konsisten.

## Alur Ringkas

```mermaid
flowchart LR
    A["Input Lab (WSL2)"] --> B["Validasi & Guard"]
    B --> C["Artefak / Bukti v0.1-lab"]
```

## Rujukan Repositori
- Berkas terkait: `cmd/, go.mod`

## Failure Mode Umum & Mitigasi
- **Risiko:** Perbedaan *input* byte antara CLI Go dan *fixture* uji.
- **Mitigasi:** Sediakan *golden test vector* yang sama untuk Python dan Go.

## Batas Cakupan
Dokumentasi ini merujuk pada snapshot `v0.1-lab` untuk keperluan verifikasi teknis dan bukan klaim sertifikasi produksi.
