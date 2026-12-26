# 9. Fixture 03 Klasik-Only

Acuan pembanding *latency* dan ukuran *handshake* klasik (`harvest-risk=yes`).

## Alur Ringkas

```mermaid
flowchart LR
    A["Input Lab (WSL2)"] --> B["Validasi & Guard"]
    B --> C["Artefak / Bukti v0.1-lab"]
```

## Rujukan Repositori
- Berkas terkait: `servers/fixtures/03-klasik-only.sh`

## Failure Mode Umum & Mitigasi
- **Risiko:** Hasil klasik keliru ditandai sebagai aman terhadap ancaman kuantum.
- **Mitigasi:** Beri label eksplisit `harvest-risk=yes` pada laporan komparasi.

## Batas Cakupan
Dokumentasi ini merujuk pada snapshot `v0.1-lab` untuk keperluan verifikasi teknis dan bukan klaim sertifikasi produksi.
