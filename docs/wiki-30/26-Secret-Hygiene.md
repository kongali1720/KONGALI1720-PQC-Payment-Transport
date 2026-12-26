# 26. Kebersihan RPC & Key

Isolasi `SEPOLIA_RPC_URL` dan `PRIVATE_KEY` agar tidak pernah masuk riwayat Git.

## Alur Ringkas

```mermaid
flowchart LR
    A["Input Lab (WSL2)"] --> B["Validasi & Guard"]
    B --> C["Artefak / Bukti v0.1-lab"]
```

## Rujukan Repositori
- Berkas terkait: `SECURITY.md, .gitignore`

## Failure Mode Umum & Mitigasi
- **Risiko:** Kebocoran kredensial di *commit*, *issue*, atau *log* CI.
- **Mitigasi:** Gunakan *secret masking*, rotasi kunci, dan *scan* sebelum *push*.

## Batas Cakupan
Dokumentasi ini merujuk pada snapshot `v0.1-lab` untuk keperluan verifikasi teknis dan bukan klaim sertifikasi produksi.
