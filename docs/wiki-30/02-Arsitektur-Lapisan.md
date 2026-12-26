# 2. Arsitektur 5 Lapisan — Batas Kepercayaan & Fail-Closed Pipeline

**Ringkasan:** Transport, identitas, skema, HSM signing, anchoring.

## Penjelasan Teknis & Kontrak

Pipeline dibagi menjadi 5 batas isolasi agar kegagalan pada lapisan atas tidak mencemari bukti lapisan bawah: L1 Transport (TLS 1.3 hybrid), L2 Identitas (ML-DSA-65 + ECDSA P-256), L3 Skema (ISO 20022 pacs.008), L4 Signing Boundary (mock/HSM), dan L5 Anchoring (Merkle root + kontrak).

- **Invarian & Batas:** Invariant utama: L5 hanya menerima batch root yang lolos L3 dan paritas hash lintas-runtime; kegagalan L1/L2 memutus koneksi sebelum parsing payload bisnis.

## Diagram Alur

```mermaid
flowchart TD
    L1["L1: TLS 1.3 X25519MLKEM768"] --> L2["L2: Dual-Sig Chain"] --> L3["L3: pacs.008 Strict Gate"] --> L4["L4: Key/HSM Boundary"] --> L5["L5: Merkle Root & Anchor"]
```

## Perintah Verifikasi (Lab)

```bash
ls -la servers/fixtures clients/python contracts
```

## Rujukan Repositori & Artefak

- `docs/02-test-matrix.md`
- `servers/`
- `clients/python/client.py`

## Failure Mode, Gejala & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Gejala / Risiko** | Komponen L5 memproses digest dari payload yang gagal validasi UETR atau mata uang. |
| **Mitigasi praktis** | Pisahkan direktori staging vs verified-batch dan wajibkan exit non-zero pada tahap ingest. |

## Batas Cakupan

Dokumentasi ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
