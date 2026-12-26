# 15. Validasi UETR & ISO 4217 — Regex UUIDv4, Mata Uang & Nominal

**Ringkasan:** Regex UUIDv4, mata uang, nominal > 0.

## Penjelasan Teknis & Kontrak

Aturan deterministik pra-batching: UETR harus memenuhi pola UUIDv4, kode mata uang harus valid ISO 4217, dan nominal settlement harus lebih besar dari 0 tanpa NaN/floating-point drift.

- **Invarian & Batas:** Invariant utama: nilai nol, negatif, atau duplikasi UETR tidak boleh masuk ke daftar leaf Merkle.

## Diagram Alur

```mermaid
flowchart LR
    IN["Tx Record"] --> U["UETR UUIDv4"] --> C["ISO 4217"] --> A["Amount > 0"] --> OK["Leaf Candidate"]
```

## Perintah Verifikasi (Lab)

```bash
python3 -m py_compile scripts/44-test-pacs008-negative.py && echo 'SYNTAX_OK'
```

## Rujukan Repositori & Artefak

- `scripts/44-test-pacs008-negative.py`

## Failure Mode, Gejala & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Gejala / Risiko** | Parsing desimal berbasis float menghasilkan pembulatan menyimpang. |
| **Mitigasi praktis** | Gunakan parsing string/decimal ketat dan uji kasus batas presisi. |

## Batas Cakupan

Dokumentasi ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
