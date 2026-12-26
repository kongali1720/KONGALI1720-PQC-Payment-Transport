# 3. WSL2 Ubuntu 24.04 — Filesystem ext4, Toolchain & Isolasi Prefix

**Ringkasan:** ext4, prefix /opt/ossl35, Go, Python, Foundry.

## Penjelasan Teknis & Kontrak

Eksekusi di filesystem ext4 WSL2 menjaga semantik symlink, permission, dan inode lock untuk Go, Python, serta Foundry. Isolasi prefix /opt/ossl35 mencegah perubahan PATH/LD_LIBRARY_PATH memengaruhi utilitas sistem.

- **Invarian & Batas:** Invariant utama: direktori kerja berada di bawah /home/kongali1720/...; validasi prefix dilakukan sebelum menjalankan binary OpenSSL 3.5.

## Diagram Alur

```mermaid
flowchart LR
    FS["ext4 /home/kongali1720"] --> ENV["scripts/env.sh"] --> BIN["/opt/ossl35 + go + python3 + forge"]
```

## Perintah Verifikasi (Lab)

```bash
pwd && go version && python3 --version && forge --version
```

## Rujukan Repositori & Artefak

- `scripts/env.sh`
- `scripts/90-preflight-audit.sh`

## Failure Mode, Gejala & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Gejala / Risiko** | Inisialisasi gagal samar akibat mount /mnt/c atau variabel lama dari sesi shell sebelumnya. |
| **Mitigasi praktis** | Gunakan subshell/env bersih dan verifikasi path absolut sebelum kompilasi. |

## Batas Cakupan

Dokumentasi ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
