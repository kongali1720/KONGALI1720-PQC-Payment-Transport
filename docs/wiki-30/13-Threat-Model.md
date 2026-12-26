# 13. Threat Model PQC — HNDL, Downgrade, Stall & Replay

**Ringkasan:** HNDL, downgrade, stall, replay.

## Penjelasan Teknis & Kontrak

Memetakan ancaman operasional pada transport pembayaran: HNDL (perekaman trafik), downgrade aktif/pasif ke grup klasik, stall/DoS akibat ukuran pesan PQC, serta replay transaksi atau sesi.

- **Invarian & Batas:** Invariant utama: kontrol kriptografi wajib dipasangkan dengan timeout, batas ukuran frame, dan idempotency/nonce.

## Diagram Alur

```mermaid
flowchart TD
    T["Threat Surface"] --> H["HNDL -> Hybrid KEM"]
    T --> D["Downgrade -> Policy Pinning"]
    T --> S["Stall -> Frame & Timeout Caps"]
    T --> R["Replay -> Nonce & Dedup"]
```

## Perintah Verifikasi (Lab)

```bash
sed -n '1,100p' docs/03-qrng-hsm-signing-threat-model.md
```

## Rujukan Repositori & Artefak

- `docs/03-qrng-hsm-signing-threat-model.md`

## Failure Mode, Gejala & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Gejala / Risiko** | Fokus hanya pada algoritma cipher sambil mengabaikan exhaustion koneksi. |
| **Mitigasi praktis** | Uji batas konkurensi dan timeout pada harness sebelum integrasi gateway. |

## Batas Cakupan

Dokumentasi ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
