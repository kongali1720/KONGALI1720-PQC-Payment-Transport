# 25. Foundry Test & Deploy

Pengujian unit (`forge test`) dan skrip *deployment* draf ke jaringan uji Sepolia.

## Alur Ringkas

```mermaid
flowchart LR
    A["Input Lab (WSL2)"] --> B["Validasi & Guard"]
    B --> C["Artefak / Bukti v0.1-lab"]
```

## Rujukan Repositori
- Berkas terkait: `foundry.toml, contracts/`

## Failure Mode Umum & Mitigasi
- **Risiko:** Deploy ke jaringan yang salah akibat *env* tidak terverifikasi.
- **Mitigasi:** Cek `chainId` dan *dry-run* sebelum mengirim transaksi *testnet*.

## Batas Cakupan
Dokumentasi ini merujuk pada snapshot `v0.1-lab` untuk keperluan verifikasi teknis dan bukan klaim sertifikasi produksi.
