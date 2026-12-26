# 17. Canonical Digest — Serialisasi Deterministik SHA-256

**Ringkasan:** Serialisasi deterministik SHA-256.

## Penjelasan Teknis & Kontrak

Menjamin dua representasi ekivalen secara semantik menghasilkan digest SHA-256 yang identik dengan mengontrol urutan field, encoding UTF-8, dan penghilangan whitespace non-signifikan.

- **Invarian & Batas:** Invariant utama: digest dihitung atas representasi kanonik yang terdokumentasi, bukan raw string acak dari transport.

## Diagram Alur

```mermaid
flowchart LR
    PAY["Payload"] --> CAN["Canonical Bytes (UTF-8)"] --> SHA["SHA-256 Digest"]
```

## Perintah Verifikasi (Lab)

```bash
grep -n -i 'canonical\|digest' docs/06-merkle-batch-anchoring.md || true
```

## Rujukan Repositori & Artefak

- `docs/06-merkle-batch-anchoring.md`

## Failure Mode, Gejala & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Gejala / Risiko** | Perbedaan pretty-print atau atribut acak memecah kecocokan bukti. |
| **Mitigasi praktis** | Kunci skema kanonisasi dan verifikasi dengan golden test vector. |

## Batas Cakupan

Dokumentasi ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
