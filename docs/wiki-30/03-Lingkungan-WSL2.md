# 3. WSL2 Ubuntu 24.04

Menjalankan harness di filesystem ext4 WSL2 dengan Go, Python, Foundry, dan prefix terisolasi `/opt/ossl35`.

## Alur Ringkas

```mermaid
flowchart LR
    A["Input Lab (WSL2)"] --> B["Validasi & Guard"]
    B --> C["Artefak / Bukti v0.1-lab"]
```

## Rujukan Repositori
- Berkas terkait: `scripts/env.sh, scripts/90-preflight-audit.sh`

## Failure Mode Umum & Mitigasi
- **Risiko:** Performa I/O lambat atau konflik *binding* saat menaruh repo di *mount* Windows (`/mnt/c`).
- **Mitigasi:** Simpan *workspace* di `/home/kongali1720/...` dan pertahankan *guard* `fail-closed` di `scripts/env.sh`.

## Batas Cakupan
Dokumentasi ini merujuk pada snapshot `v0.1-lab` untuk keperluan verifikasi teknis dan bukan klaim sertifikasi produksi.
