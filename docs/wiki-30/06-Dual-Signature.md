# 6. Dual-Signature ML-DSA-65/ECDSA — Pemisahan Identitas & Kompatibilitas

**Ringkasan:** Pemisahan identitas KEM dan verifikasi sertifikat.

## Penjelasan Teknis

Model autentikasi ganda menggabungkan ML-DSA-65 (PQC) dan ECDSA P-256 (klasik) pada skenario uji lab untuk mengukur kompatibilitas rantai sertifikat, overhead ukuran pesan, dan perilaku verifikator saat transisi.

## Diagram Alur

```mermaid
flowchart LR
    C["Cert Chain"] --> M["ML-DSA-65 Verify"]
    C --> E["ECDSA P-256 Verify"]
    M --> R["Policy Gate"]
    E --> R
```

## Rujukan Repositori & Artefak

- `scripts/10-gen-certs.sh`
- `docs/03-qrng-hsm-signing-threat-model.md`

## Failure Mode & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Risiko utama** | Ukuran signature/sertifikat melampaui batas buffer parser atau timeout TLS. |
| **Mitigasi praktis** | Uji batas MTU/fragmentasi pada fixture lab sebelum menargetkan gateway mitra. |

## Batas Cakupan

Dokumen ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
