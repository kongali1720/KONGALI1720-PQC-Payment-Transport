# 21. Go cmd/merkle-anchor — CLI Verifikasi Batch Berbasis crypto/sha256

**Ringkasan:** CLI Go crypto/sha256.

## Penjelasan Teknis

Utilitas CLI Go yang menghitung root batch dan memverifikasi artefak menggunakan paket standar crypto/sha256 agar mudah diintegrasikan ke pipeline otomasi.

## Diagram Alur

```mermaid
flowchart LR
    IN["Batch JSON/Leaves"] --> CLI["cmd/merkle-anchor"] --> OUT["Root Hex + Exit Code"]
```

## Rujukan Repositori & Artefak

- `cmd/`
- `go.mod`

## Failure Mode & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Risiko utama** | Error handling CLI tidak mengembalikan non-zero saat verifikasi gagal. |
| **Mitigasi praktis** | Pastikan kegagalan proof/IO mengembalikan error eksplisit dan exit code != 0. |

## Batas Cakupan

Dokumen ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
