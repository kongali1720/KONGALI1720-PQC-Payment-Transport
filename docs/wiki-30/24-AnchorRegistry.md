# 24. Kontrak AnchorRegistry.sol — Skema Komitmen & Verifikasi

**Ringkasan:** AnchorRecord, BatchAnchored, verifyAnchor.

## Penjelasan Teknis & Kontrak

Mendokumentasikan struktur penyimpanan AnchorRecord, event BatchAnchored, dan fungsi verifyAnchor pada draf kontrak AnchorRegistry.sol untuk pencatatan komitmen batch.

- **Invarian & Batas:** Invariant utama: batchId yang sudah di-anchor tidak boleh ditimpa secara diam-diam (immutability guard).

## Diagram Alur

```mermaid
flowchart LR
    CALL["anchorBatch()"] --> GUARD{"Exists?"}
    GUARD -->|No| STORE["Save AnchorRecord + Emit"]
    GUARD -->|Yes| REV["Revert"]
```

## Perintah Verifikasi (Lab)

```bash
ls -la contracts/AnchorRegistry.sol
```

## Rujukan Repositori & Artefak

- `contracts/AnchorRegistry.sol`

## Failure Mode, Gejala & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Gejala / Risiko** | Event tidak terindeks atau duplikasi batchId merusak jejak audit. |
| **Mitigasi praktis** | Uji revert duplikasi dan verifikasi event di Foundry. |

## Batas Cakupan

Dokumentasi ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
