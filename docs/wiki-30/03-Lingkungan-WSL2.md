# 3. WSL2 Ubuntu 24.04 — Filesystem ext4, Toolchain & Isolasi Workspace

**Ringkasan:** ext4, prefix /opt/ossl35, Go, Python, Foundry.

## Penjelasan Teknis

Seluruh kompilasi dan eksekusi harness dijalankan di filesystem ext4 WSL2 (/home/kongali1720/...) agar permission, symlink, dan performa I/O stabil. Toolchain Go, Python, dan Foundry dipasangkan dengan prefix /opt/ossl35 melalui guard eksplisit.

## Diagram Alur

```mermaid
flowchart LR
    W["ext4 Workspace"] --> E["scripts/env.sh Guard"] --> T["OpenSSL 3.5 + Go + Python + Foundry"]
```

## Rujukan Repositori & Artefak

- `scripts/env.sh`
- `scripts/90-preflight-audit.sh`

## Failure Mode & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Risiko utama** | Menaruh repo di /mnt/c sehingga build lambat atau atribut file tidak konsisten. |
| **Mitigasi praktis** | Jaga repo di ext4 WSL2 dan verifikasi pwd serta status Git sebelum eksekusi skrip. |

## Batas Cakupan

Dokumen ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
