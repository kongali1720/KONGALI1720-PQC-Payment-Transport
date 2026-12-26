# 13. Threat Model PQC — HNDL, Downgrade, Stall & Replay

**Ringkasan:** HNDL, downgrade, stall, replay.

## Penjelasan Teknis

Memetakan ancaman utama pada jalur pembayaran: HNDL (perekaman trafik), downgrade ke grup klasik, DoS/stall akibat payload PQC lebih besar, dan replay transaksi/sesi.

## Diagram Alur

```mermaid
flowchart TD
    TM["Threat Model"] --> H["HNDL -> Hybrid KEM"]
    TM --> D["Downgrade -> Policy Pinning"]
    TM --> S["Stall -> Timeout & Limits"]
    TM --> R["Replay -> Nonce & Idempotency"]
```

## Rujukan Repositori & Artefak

- `docs/03-qrng-hsm-signing-threat-model.md`

## Failure Mode & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Risiko utama** | Mengandalkan satu kontrol kriptografi tanpa batas waktu dan idempotensi. |
| **Mitigasi praktis** | Pasangkan TLS hybrid dengan validasi timestamp/nonce dan rate limit. |

## Batas Cakupan

Dokumen ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
