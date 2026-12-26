# 19. Domain Separation SHA-256 — Prefix Konteks Lintas Jaringan

**Ringkasan:** Prefix evm-testnet, btc-testnet, fabric-audit.

## Penjelasan Teknis & Kontrak

Menyisipkan prefix domain eksplisit (evm-testnet, btc-testnet, fabric-audit) pada konstruksi hash leaf/node untuk mencegah replay proof lintas jaringan atau lintas lingkungan.

- **Invarian & Batas:** Invariant utama: domain tag bersifat wajib dan tidak boleh dikosongkan atau diganti secara dinamis tanpa audit.

## Diagram Alur

```mermaid
flowchart LR
    TAG["Domain Tag"] --> JOIN["Tag || Canonical Payload"] --> HASH["SHA-256"]
```

## Perintah Verifikasi (Lab)

```bash
grep -nE 'evm-testnet|btc-testnet|fabric-audit' docs/06-merkle-batch-anchoring.md || true
```

## Rujukan Repositori & Artefak

- `docs/06-merkle-batch-anchoring.md`

## Failure Mode, Gejala & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Gejala / Risiko** | Proof dari satu konteks ledger diterima oleh verifier konteks lain. |
| **Mitigasi praktis** | Samakan konstanta domain di Python, Go, dan skenario uji kontrak. |

## Batas Cakupan

Dokumentasi ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
