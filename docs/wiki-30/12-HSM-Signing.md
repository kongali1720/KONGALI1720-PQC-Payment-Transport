# 12. Batas Kunci HSM — Isolasi Private Key & Rotasi Terjadwal

**Ringkasan:** Isolasi private key & rotasi terjadwal.

## Penjelasan Teknis & Kontrak

Membedakan penandatanganan mock di WSL2 dari modul HSM/FIPS produksi. Kunci privat tidak boleh diekspor dalam bentuk plaintext, akses dibatasi melalui API signing, dan rotasi terjadwal harus didukung oleh rantai sertifikat.

- **Invarian & Batas:** Invariant utama: tidak ada private key non-ephemeral atau kredensial nyata yang disimpan di working tree Git.

## Diagram Alur

```mermaid
flowchart LR
    SVC["Signer Client"] --> BOUND["Signing Boundary"] --> STORE["HSM / Isolated Keyring"] --> ROT["Scheduled Rotation"]
```

## Perintah Verifikasi (Lab)

```bash
git ls-files | grep -iE '\.(pem|key|p12|pfx)$' || echo 'NO_KEY_FILES'
```

## Rujukan Repositori & Artefak

- `docs/03-qrng-hsm-signing-threat-model.md`
- `SECURITY.md`

## Failure Mode, Gejala & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Gejala / Risiko** | Artifact sertifikat uji ikut ter-commit atau dipakai ulang lintas lingkungan. |
| **Mitigasi praktis** | Generate sertifikat lab secara lokal/ephemeral dan audit .gitignore. |

## Batas Cakupan

Dokumentasi ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
