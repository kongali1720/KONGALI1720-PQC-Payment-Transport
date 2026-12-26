# 19. Domain Separation SHA-256 — Prefix Konteks Lintas Jaringan

**Ringkasan:** Prefix evm-testnet, btc-testnet, fabric-audit.

## Penjelasan Teknis

Menambahkan prefix domain eksplisit (evm-testnet, btc-testnet, fabric-audit) pada konstruksi hash agar bukti dari satu konteks tidak dapat direplay atau dicampur dengan konteks lain.

## Diagram Alur

```mermaid
flowchart LR
    CTX["Domain Prefix"] --> CAT["Prefix || Payload"] --> SHA["SHA-256"]
```

## Rujukan Repositori & Artefak

- `docs/06-merkle-batch-anchoring.md`

## Failure Mode & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Risiko utama** | Collision atau reuse proof lintas ledger/lingkungan. |
| **Mitigasi praktis** | Wajibkan konstanta domain yang sama di Python, Go, dan pengujian kontrak. |

## Batas Cakupan

Dokumen ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
