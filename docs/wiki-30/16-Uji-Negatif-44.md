# 16. Suite Uji Negatif (Script 44) — Penolakan Deterministik Payload Cacat

**Ringkasan:** Penolakan deterministik payload cacat.

## Penjelasan Teknis & Kontrak

Mengatur pengujian negatif otomatis terhadap payload pacs.008 yang dimutasi (field hilang, UETR rusak, mata uang tidak valid, nominal <= 0) untuk membuktikan validator gagal secara konsisten.

- **Invarian & Batas:** Invariant utama: setiap mutasi negatif harus menghasilkan penolakan eksplisit (exit code != 0).

## Diagram Alur

```mermaid
flowchart LR
    MUT["Mutated Payloads"] --> S44["44-test-pacs008-negative.py"] --> CHK["Assert Reject"]
```

## Perintah Verifikasi (Lab)

```bash
python3 scripts/44-test-pacs008-negative.py 2>&1 || true
```

## Rujukan Repositori & Artefak

- `scripts/44-test-pacs008-negative.py`

## Failure Mode, Gejala & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Gejala / Risiko** | Refaktor validator secara tidak sengaja mengubah perilaku menjadi warning-only. |
| **Mitigasi praktis** | Pertahankan assertion exit code di suite uji sebelum merilis tag. |

## Batas Cakupan

Dokumentasi ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
