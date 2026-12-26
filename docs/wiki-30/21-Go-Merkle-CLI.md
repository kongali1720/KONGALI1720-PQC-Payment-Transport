# 21. Go cmd/merkle-anchor — CLI Verifikasi Batch Berbasis crypto/sha256

**Ringkasan:** CLI Go crypto/sha256.

## Penjelasan Teknis & Kontrak

Utilitas CLI Go berbasis crypto/sha256 untuk menghitung batch root dan memverifikasi bukti secara cepat di pipeline otomasi maupun pemeriksaan manual.

- **Invarian & Batas:** Invariant utama: setiap kesalahan parsing, IO, atau mismatch root mengembalikan error eksplisit dan exit code non-zero.

## Diagram Alur

```mermaid
flowchart LR
    IN["Batch Input"] --> CLI["cmd/merkle-anchor"] --> OUT["Root Hex / Exit Code"]
```

## Perintah Verifikasi (Lab)

```bash
go test ./... 2>&1 || true
```

## Rujukan Repositori & Artefak

- `cmd/`
- `go.mod`

## Failure Mode, Gejala & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Gejala / Risiko** | CLI mencetak pesan error di stdout tetapi tetap keluar dengan status 0. |
| **Mitigasi praktis** | Pisahkan output data dari diagnostik dan uji exit code di test suite. |

## Batas Cakupan

Dokumentasi ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
