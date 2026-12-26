# 1. Gambaran Umum KONGALI1720 — Kontrak Lab v0.1-lab & Batas Klaim

**Ringkasan:** TLS 1.3 hybrid X25519MLKEM768, dual-sign, pacs.008, Merkle parity, AnchorRegistry.

## Penjelasan Teknis & Kontrak

Repositori ini memisahkan pembuktian teknis di WSL2 (Ubuntu 24.04) dari klaim kesiapan produksi. Setiap klaim pada v0.1-lab terikat pada artefak yang dapat diulang: guard fail-closed di scripts/env.sh, matriks fixture 01-04, validasi skema pacs.008, paritas Merkle Python/Go, dan draf AnchorRegistry.sol.

- **Invarian & Batas:** Invariant utama: tidak ada fallback klasik diam-diam saat profil hybrid diminta; exit code 0 hanya menandakan kelulusan kriteria fixture, bukan sertifikasi FIPS/HSM.

## Diagram Alur

```mermaid
flowchart LR
    A["WSL2 ext4 Lab"] --> B["scripts/env.sh Guard"] --> C["TLS 1.3 Hybrid + Dual-Sig"] --> D["pacs.008 + Merkle Parity"] --> E["AnchorRegistry Draft"]
```

## Perintah Verifikasi (Lab)

```bash
bash scripts/90-preflight-audit.sh && git status -sb
```

## Rujukan Repositori & Artefak

- `scripts/env.sh`
- `scripts/20-run-matrix.sh`
- `docs/EXECUTIVE-SUMMARY-v0.1-lab.md`

## Failure Mode, Gejala & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Gejala / Risiko** | Log lulus pada fixture 01 dibaca sebagai bukti 'quantum-safe in production'. |
| **Mitigasi praktis** | Lampirkan metadata profil (groups, cert chain, harvest-risk) pada setiap laporan rilis. |

## Batas Cakupan

Dokumentasi ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
