# 16. Suite Uji Negatif (Script 44) — Penolakan Deterministik Payload Cacat

**Ringkasan:** Penolakan deterministik payload cacat.

## Penjelasan Teknis

Menguraikan kasus uji negatif pada scripts/44-test-pacs008-negative.py (XML rusak, UETR invalid, mata uang salah, nominal tidak valid) untuk memastikan setiap cacat ditolak dengan kode keluar yang konsisten.

## Diagram Alur

```mermaid
flowchart LR
    BAD["Mutated Fixtures"] --> S44["44-test-pacs008-negative.py"] --> REJ["Non-Zero Reject Verified"]
```

## Rujukan Repositori & Artefak

- `scripts/44-test-pacs008-negative.py`

## Failure Mode & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Risiko utama** | Perubahan regex/parser secara diam-diam meloloskan payload cacat. |
| **Mitigasi praktis** | Sertakan eksekusi skrip 44 pada checklist audit sebelum tag rilis. |

## Batas Cakupan

Dokumen ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
