# 1. Gambaran Umum KONGALI1720 — Transport PQC & Verifikasi v0.1-lab

**Ringkasan:** TLS 1.3 hybrid X25519MLKEM768, dual-sign, pacs.008, Merkle parity, AnchorRegistry.

## Penjelasan Teknis

Repositori ini menguji pengerasan transport layer pembayaran sebelum migrasi pasca-kuantum penuh. Fokus utamanya bukan sekadar mengganti algoritma, melainkan memverifikasi apakah handshake hybrid, validasi pesan ISO 20022, dan pengikatan batch root dapat berjalan deterministik di WSL2 tanpa menyamarkan batas kesiapan produksi.

## Diagram Alur

```mermaid
flowchart LR
    A["WSL2 Lab v0.1-lab"] --> B["TLS 1.3 X25519MLKEM768"] --> C["ISO 20022 pacs.008"] --> D["Merkle Root Parity"] --> E["AnchorRegistry Draft"]
```

## Rujukan Repositori & Artefak

- `scripts/env.sh (fail-closed /opt/ossl35)`
- `scripts/20-run-matrix.sh (fixture 01-04)`
- `docs/EXECUTIVE-SUMMARY-v0.1-lab.md`

## Failure Mode & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Risiko utama** | Klaim 'PQC-ready' di presentasi eksekutif padahal fallback klasik masih aktif. |
| **Mitigasi praktis** | Pisahkan artefak rilis v0.1-lab dari klaim produksi; wajibkan exit code tegas pada matriks uji. |

## Batas Cakupan

Dokumen ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
