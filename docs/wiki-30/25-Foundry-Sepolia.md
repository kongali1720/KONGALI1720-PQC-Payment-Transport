# 25. Foundry Test & Deploy — forge test & Alur Uji Sepolia

**Ringkasan:** forge test, script 50 deploy Sepolia.

## Penjelasan Teknis & Kontrak

Alur verifikasi kontrak menggunakan forge test, simulasi transaksi, dan deployment draf ke Sepolia sebelum mencatat alamat kontrak pada dokumentasi.

- **Invarian & Batas:** Invariant utama: deployment draf wajib memverifikasi chainId dan tidak memakai kunci operasional utama.

## Diagram Alur

```mermaid
flowchart LR
    TEST["forge test"] --> SIM["Simulate / Dry-Run"] --> DEP["Sepolia Deploy"] --> VER["Record Address"]
```

## Perintah Verifikasi (Lab)

```bash
forge --version && cat foundry.toml
```

## Rujukan Repositori & Artefak

- `foundry.toml`
- `contracts/`

## Failure Mode, Gejala & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Gejala / Risiko** | Alamat kontrak salah jaringan atau broadcast tidak tersimpan. |
| **Mitigasi praktis** | Kunci chainId pada skrip deploy dan arsipkan log verifikasi. |

## Batas Cakupan

Dokumentasi ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
