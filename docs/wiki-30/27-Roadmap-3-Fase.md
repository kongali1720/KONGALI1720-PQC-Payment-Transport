# 27. Roadmap 3 Fase — Sandbox WSL2, Sepolia & Audit HSM

**Ringkasan:** Sandbox WSL2, Sepolia, Audit HSM.

## Penjelasan Teknis & Kontrak

Jalur maturitas bertahap: Fase 1 mengunci harness & fail-closed di WSL2 (v0.1-lab), Fase 2 menguji anchoring & paritas di Sepolia (v0.2), Fase 3 menjalani audit HSM, threat model, dan kepatuhan mitra.

- **Invarian & Batas:** Invariant utama: kenaikan fase ditentukan oleh exit criteria terukur, bukan target tanggal semata.

## Diagram Alur

```mermaid
flowchart LR
    P1["Fase 1: WSL2 v0.1-lab"] --> P2["Fase 2: Sepolia v0.2"] --> P3["Fase 3: HSM & Audit"]
```

## Perintah Verifikasi (Lab)

```bash
sed -n '1,100p' docs/ROADMAP-v0.2-TESTNET-AUDIT.md
```

## Rujukan Repositori & Artefak

- `docs/ROADMAP-v0.2-TESTNET-AUDIT.md`

## Failure Mode, Gejala & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Gejala / Risiko** | Melompati pengujian negatif dan paritas lintas bahasa saat integrasi awal. |
| **Mitigasi praktis** | Jadikan hasil fixture 01-04, script 44, dan paritas Merkle sebagai prasyarat fase. |

## Batas Cakupan

Dokumentasi ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
