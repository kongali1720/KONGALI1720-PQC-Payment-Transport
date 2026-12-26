# 6. Dual-Signature ML-DSA-65/ECDSA — Pemisahan Identitas & Overhead

**Ringkasan:** Pemisahan identitas KEM dan verifikasi sertifikat.

## Penjelasan Teknis & Kontrak

Autentikasi ganda mengombinasikan ML-DSA-65 dan ECDSA P-256 pada skenario lab untuk mengevaluasi kompatibilitas rantai sertifikat, ukuran frame, serta waktu verifikasi di sisi klien dan server.

- **Invarian & Batas:** Invariant utama: kedua verifikasi (PQC & klasik) harus dievaluasi sesuai profil fixture; perbedaan ukuran key/signature tidak boleh memicu truncation buffer.

## Diagram Alur

```mermaid
flowchart LR
    CHAIN["Cert + Sig Bundle"] --> PQC["ML-DSA-65 Verify"]
    CHAIN --> EC["ECDSA P-256 Verify"]
    PQC --> GATE["Dual Policy Gate"]
    EC --> GATE
```

## Perintah Verifikasi (Lab)

```bash
ls -la scripts/10-gen-certs.sh
```

## Rujukan Repositori & Artefak

- `scripts/10-gen-certs.sh`
- `docs/03-qrng-hsm-signing-threat-model.md`

## Failure Mode, Gejala & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Gejala / Risiko** | Timeout handshake atau fragmentasi berlebih akibat ukuran sertifikat hybrid. |
| **Mitigasi praktis** | Ukur ukuran artifact sertifikat dan sesuaikan timeout/buffer pada harness lab. |

## Batas Cakupan

Dokumentasi ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
