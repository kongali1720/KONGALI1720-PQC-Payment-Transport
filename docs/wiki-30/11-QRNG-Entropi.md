# 11. Desain Entropi QRNG — Health Check RCT/APT & Seeding DRBG

**Ringkasan:** RCT/APT health check & DRBG seed.

## Penjelasan Teknis & Kontrak

Menjelaskan batas integrasi sumber entropi eksternal/QRNG ke DRBG pada lingkungan lab. Aliran acak harus melalui health check (Repetition Count Test & Adaptive Proportion Test) sebelum dipakai membangkitkan material kunci.

- **Invarian & Batas:** Invariant utama: kegagalan health check menghentikan seeding dan tidak boleh jatuh ke fallback statis.

## Diagram Alur

```mermaid
flowchart LR
    QRNG["Entropy Stream"] --> RCT["RCT / APT Check"] --> DRBG["DRBG Reseed"] --> KEY["Ephemeral Material"]
```

## Perintah Verifikasi (Lab)

```bash
grep -n -i 'qrng\|drbg\|entropy' docs/03-qrng-hsm-signing-threat-model.md || true
```

## Rujukan Repositori & Artefak

- `docs/03-qrng-hsm-signing-threat-model.md`

## Failure Mode, Gejala & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Gejala / Risiko** | Stuck bit atau korelasi berulang pada feed uji tidak terdeteksi. |
| **Mitigasi praktis** | Catat status health check di log diagnostik dan batasi pemakaian pada sesi lab. |

## Batas Cakupan

Dokumentasi ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
