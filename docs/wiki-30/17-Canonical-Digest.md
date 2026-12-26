# 17. Canonical Digest — Serialisasi Deterministik SHA-256

**Ringkasan:** Serialisasi deterministik SHA-256.

## Penjelasan Teknis

Menjelaskan normalisasi payload sebelum di-hash SHA-256 agar perbedaan whitespace, urutan atribut, atau encoding tidak menghasilkan digest yang berbeda untuk transaksi yang sama.

## Diagram Alur

```mermaid
flowchart LR
    RAW["Raw Message"] --> NORM["Canonical Encoding"] --> H["SHA-256 Digest"]
```

## Rujukan Repositori & Artefak

- `docs/06-merkle-batch-anchoring.md`

## Failure Mode & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Risiko utama** | Digest tidak cocok antar-layanan karena locale atau serialisasi berbeda. |
| **Mitigasi praktis** | Bekukan aturan kanonisasi dan uji dengan golden vector lintas bahasa. |

## Batas Cakupan

Dokumen ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
