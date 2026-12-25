# Merkle Batching & Pre-Anchoring (KONGALI1720)
- **Skrip Python**: `python3 scripts/40-merkle-anchor.py --input logs/tx-batch.jsonl --output logs/anchor-evm.json --target evm-testnet`
- **Skrip Go**: `go run ./cmd/merkle-anchor --input logs/tx-batch.jsonl --output logs/anchor-btc.json --target btc-testnet`
- **Domain Separation**: tiap *target* (`evm-testnet`, `btc-testnet`, `fabric-audit`) memakai *prefix* terpisah agar *leaf/parent* tidak saling *collision* lintas jaringan.
- **Catatan Anchoring**:
  - **EVM / Ethereum (testnet dulu)**: kirim `merkle_root_0x` (`bytes32`) ke kontrak *anchor* atau *event log*.
  - **Bitcoin (testnet dulu)**: *commit* `merkle_root_hex` (32 byte) via *OP_RETURN* / *taproot* *script-path* setelah *batch* terverifikasi di *Fabric*.

## Verifikasi Paritas & Testnet
- Jalankan `python3 scripts/43-check-merkle-parity.py --input logs/pacs008-batch.jsonl --target evm-testnet` sebelum *anchoring*.
- Jalankan `python3 scripts/41-verify-merkle-proof.py --self-test` dan `python3 scripts/44-test-pacs008-negative.py`.
