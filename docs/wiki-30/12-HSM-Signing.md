# 12. Batas Kunci HSM — Isolasi Private Key & Rotasi Terjadwal

**Ringkasan:** Isolasi private key & rotasi terjadwal.

## Penjelasan Teknis

Menjelaskan batas mock/software signing di WSL2 dibanding HSM berstandar di produksi: private key tidak boleh diekspor mentah, rotasi harus terjadwal, dan audit trail harus mencatat ID kunci.

## Diagram Alur

```mermaid
flowchart LR
    APP["Payment Service"] --> API["Signing Boundary"] --> HSM["Isolated Key Store / Rotation"]
```

## Rujukan Repositori & Artefak

- `docs/03-qrng-hsm-signing-threat-model.md`
- `SECURITY.md`

## Failure Mode & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Risiko utama** | Kunci privat uji atau kredensial ikut ter-commit ke Git. |
| **Mitigasi praktis** | Gunakan ephemeral cert untuk lab, .gitignore ketat, dan pemindaian secret. |

## Batas Cakupan

Dokumen ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
