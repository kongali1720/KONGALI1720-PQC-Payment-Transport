# Rilis v0.1-lab — KONGALI1720-PQC-Payment-Transport

- **Commit Acuan**: `f4dbe80` (`main`)
- **Lingkup**: Laboratorium & harness verifikasi WSL2 (Ubuntu 24.04, OpenSSL 3.5 di `/opt/ossl35`, Go, Python, Foundry)

## Isi Paket
1. **Transport & Test Matrix**: `X25519MLKEM768`, *dual-signature* (`ML-DSA-65` + `ECDSA P-256`), *fixture* `01`–`04`.
2. **ISO 20022 `pacs.008`**: ekstraktor & validator ketat (`UETR`, ISO 4217, nominal positif) + *negative test suite*.
3. **Merkle Batching & Parity**: `40-merkle-anchor.py`, `cmd/merkle-anchor`, `41-verify-merkle-proof.py`, `43-check-merkle-parity.py`.
4. **EVM Testnet Draft**: `contracts/AnchorRegistry.sol`, `foundry.toml`, `script/DeployAnchorRegistry.s.sol`, `test/AnchorRegistry.t.sol`, `scripts/50-deploy-sepolia.sh`.
5. **Dokumentasi & Runbook**: `docs/00`–`docs/08`, `docs/ACHIEVEMENTS-RUNBOOK.md`, `docs/GALAXY-BRAIN-QA-DRAFTS.md`.
