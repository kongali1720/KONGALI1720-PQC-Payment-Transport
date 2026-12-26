# 4. Build OpenSSL 3.5 & liboqs — Prefix Terisolasi /opt/ossl35

**Ringkasan:** Prefix terpisah /opt/ossl35 tanpa menimpa sistem.

## Penjelasan Teknis & Kontrak

OpenSSL 3.5 dan liboqs dibangun dengan prefix terpisah (/opt/ossl35) agar provider PQC dapat diuji tanpa mengubah /usr/bin/openssl. Variabel OPENSSL_MODULES dan library path diarahkan secara eksplisit oleh harness.

- **Invarian & Batas:** Invariant utama: bila /opt/ossl35/bin/openssl tidak tersedia atau gagal load provider, harness wajib fail-closed dan tidak jatuh ke binary OS.

## Diagram Alur

```mermaid
flowchart LR
    SRC["liboqs + OpenSSL 3.5"] --> CFG["--prefix=/opt/ossl35"] --> MOD["oqsprovider.so"] --> CHK["Fail-Closed Guard"]
```

## Perintah Verifikasi (Lab)

```bash
/opt/ossl35/bin/openssl version -a 2>&1 || true
```

## Rujukan Repositori & Artefak

- `scripts/00-build-ossl35.sh`
- `scripts/env.sh`

## Failure Mode, Gejala & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Gejala / Risiko** | Provider tidak terdaftar sehingga handshake hybrid gagal dengan error unknown group. |
| **Mitigasi praktis** | Audit OPENSSL_CONF dan OPENSSL_MODULES pada preflight sebelum menjalankan fixture. |

## Batas Cakupan

Dokumentasi ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
