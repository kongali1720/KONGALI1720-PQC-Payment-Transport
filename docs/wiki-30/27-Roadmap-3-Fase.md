# 27. Roadmap 3 Fase — Sandbox WSL2, Sepolia & Audit HSM

**Ringkasan:** Sandbox WSL2, Sepolia, Audit HSM.

## Penjelasan Teknis

Rencana bertahap: Fase 1 mengunci harness & fail-closed di WSL2 (v0.1-lab), Fase 2 menguji anchoring & paritas di testnet Sepolia (v0.2), Fase 3 menjalani audit HSM, threat model, dan kepatuhan mitra.

## Diagram Alur

```mermaid
flowchart LR
    P1["Fase 1: WSL2 v0.1-lab"] --> P2["Fase 2: Sepolia v0.2"] --> P3["Fase 3: HSM & Audit"]
```

## Rujukan Repositori & Artefak

- `docs/ROADMAP-v0.2-TESTNET-AUDIT.md`

## Failure Mode & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Risiko utama** | Melompati validasi deterministik langsung ke integrasi produksi. |
| **Mitigasi praktis** | Gunakan exit criteria terukur untuk naik dari satu fase ke fase berikutnya. |

## Batas Cakupan

Dokumen ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
