# 4. Build OpenSSL 3.5 & liboqs — Prefix Terpisah /opt/ossl35

**Ringkasan:** Prefix terpisah /opt/ossl35 tanpa menimpa sistem.

## Penjelasan Teknis

OpenSSL 3.5 dan liboqs dikompilasi ke prefix /opt/ossl35 agar eksperimen provider PQC tidak merusak paket OpenSSL bawaan Ubuntu. PATH, LD_LIBRARY_PATH, dan OPENSSL_MODULES hanya aktif di sesi harness yang sudah lolos validasi.

## Diagram Alur

```mermaid
flowchart LR
    S["liboqs + OpenSSL 3.5 Src"] --> B["Build Prefix /opt/ossl35"] --> G["Fail-Closed Check"]
```

## Rujukan Repositori & Artefak

- `scripts/00-build-ossl35.sh`
- `scripts/env.sh`

## Failure Mode & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Risiko utama** | Prefix /opt/ossl35 hilang atau korup tetapi skrip tetap memakai openssl bawaan OS. |
| **Mitigasi praktis** | Pertahankan fail-closed guard di scripts/env.sh agar langsung return/exit 1 bila binary tidak ada. |

## Batas Cakupan

Dokumen ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
