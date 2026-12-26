# 6. Dual-Signature ML-DSA-65/ECDSA

Memisahkan verifikasi sertifikat dan bukti autentikasi menggunakan `ML-DSA-65` + `ECDSA P-256` di lab.

## Alur Ringkas

```mermaid
flowchart LR
    A["Input Lab (WSL2)"] --> B["Validasi & Guard"]
    B --> C["Artefak / Bukti v0.1-lab"]
```

## Rujukan Repositori
- Berkas terkait: `scripts/10-gen-certs.sh, docs/03-qrng-hsm-signing-threat-model.md`

## Failure Mode Umum & Mitigasi
- **Risiko:** Ketidakcocokan rantai kepercayaan atau ukuran *payload* melampaui batas buffer klien.
- **Mitigasi:** Uji batas ukuran *handshake* dan masa berlaku sertifikat pada *fixture* terisolasi.

## Batas Cakupan
Dokumentasi ini merujuk pada snapshot `v0.1-lab` untuk keperluan verifikasi teknis dan bukan klaim sertifikasi produksi.
