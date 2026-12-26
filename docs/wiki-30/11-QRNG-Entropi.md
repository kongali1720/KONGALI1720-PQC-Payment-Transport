# 11. Desain Entropi QRNG — Health Check RCT/APT & Seeding DRBG

**Ringkasan:** RCT/APT health check & DRBG seed.

## Penjelasan Teknis

Membahas pemisahan antara sumber entropi eksternal/QRNG dan conditioning DRBG di lab. Setiap aliran acak harus melewati uji kesehatan (Repetition Count & Adaptive Proportion) sebelum dipakai membangkitkan kunci atau nonce.

## Diagram Alur

```mermaid
flowchart LR
    SRC["Entropy Source"] --> HC["RCT / APT Health Check"] --> DRBG["DRBG Conditioning"]
```

## Rujukan Repositori & Artefak

- `docs/03-qrng-hsm-signing-threat-model.md`

## Failure Mode & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Risiko utama** | Stall atau bias pada sumber entropi tidak terdeteksi. |
| **Mitigasi praktis** | Terapkan fail-closed saat health check gagal dan hindari fallback ke konstanta. |

## Batas Cakupan

Dokumen ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
