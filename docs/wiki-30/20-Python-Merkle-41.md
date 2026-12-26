# 20. Python Merkle Verifier — Pembangunan Pohon & Self-Test Proof

**Ringkasan:** Self-test inclusion proof.

## Penjelasan Teknis

Referensi implementasi Python untuk membangun pohon Merkle, menghasilkan merkle_root_hex, dan memverifikasi inclusion proof secara mandiri pada suite lab.

## Diagram Alur

```mermaid
flowchart LR
    LEAVES["Leaves"] --> TREE["Build Tree (Python)"] --> PROOF["Verify Inclusion Proof"]
```

## Rujukan Repositori & Artefak

- `docs/06-merkle-batch-anchoring.md`

## Failure Mode & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Risiko utama** | Format hex uppercase/lowercase atau byte order tidak konsisten. |
| **Mitigasi praktis** | Standarkan output ke lowercase hex tanpa prefix pada layer internal. |

## Batas Cakupan

Dokumen ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
