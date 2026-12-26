# 15. Validasi UETR & ISO 4217 — UUIDv4, Mata Uang & Nominal

**Ringkasan:** Regex UUIDv4, mata uang, nominal > 0.

## Penjelasan Teknis

Aturan gerbang sebelum hashing: UETR wajib memenuhi format UUIDv4, kode mata uang mengikuti ISO 4217, dan IntrBkSttlmAmt harus bernilai positif dengan presisi terkontrol.

## Diagram Alur

```mermaid
flowchart LR
    IN["Payload"] --> U["UUIDv4 UETR"] --> C["ISO 4217"] --> A["Amount > 0"] --> OK["Accept"]
```

## Rujukan Repositori & Artefak

- `scripts/44-test-pacs008-negative.py`

## Failure Mode & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Risiko utama** | Nominal nol/negatif atau UETR duplikat masuk ke batch root. |
| **Mitigasi praktis** | Jalankan validasi deterministik di lapisan ingest sebelum membangun leaf. |

## Batas Cakupan

Dokumen ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
