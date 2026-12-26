# 27. Roadmap 3 Fase

Tahapan terukur: Sandbox WSL2 (`v0.1-lab`), *testnet* Sepolia (`v0.2`), lalu audit HSM & kepatuhan.

## Alur Ringkas

```mermaid
flowchart LR
    A["Input Lab (WSL2)"] --> B["Validasi & Guard"]
    B --> C["Artefak / Bukti v0.1-lab"]
```

## Rujukan Repositori
- Berkas terkait: `docs/ROADMAP-v0.2-TESTNET-AUDIT.md`

## Failure Mode Umum & Mitigasi
- **Risiko:** Melompati fase audit langsung ke integrasi mitra.
- **Mitigasi:** Tetapkan *exit criteria* objektif untuk tiap transisi fase.

## Batas Cakupan
Dokumentasi ini merujuk pada snapshot `v0.1-lab` untuk keperluan verifikasi teknis dan bukan klaim sertifikasi produksi.
