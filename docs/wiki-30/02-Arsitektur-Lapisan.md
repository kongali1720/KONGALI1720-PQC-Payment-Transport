# 2. Arsitektur 5 Lapisan — Isolasi Transport, Identitas, Skema & Anchoring

**Ringkasan:** Transport, identitas, skema, HSM signing, anchoring.

## Penjelasan Teknis

Arsitektur dibagi menjadi 5 batas tanggung jawab agar kegagalan pada satu lapisan tidak merusak bukti lapisan lain: (1) transport TLS 1.3 hybrid, (2) identitas dual-signature, (3) validasi ketat pacs.008, (4) batas penandatanganan kunci/HSM, dan (5) anchoring Merkle batch root.

## Diagram Alur

```mermaid
flowchart TD
    L1["L1: TLS 1.3 Hybrid"] --> L2["L2: Dual-Signature"] --> L3["L3: pacs.008 Schema"] --> L4["L4: Key/HSM Boundary"] --> L5["L5: Batch Anchoring"]
```

## Rujukan Repositori & Artefak

- `docs/02-test-matrix.md`
- `servers/`
- `clients/python/client.py`

## Failure Mode & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Risiko utama** | Menganggap koneksi TLS lulus berarti payload pembayaran dan digest batch sudah sah. |
| **Mitigasi praktis** | Terapkan gerbang validasi berurutan; blokir anchoring jika validasi skema atau paritas gagal. |

## Batas Cakupan

Dokumen ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
