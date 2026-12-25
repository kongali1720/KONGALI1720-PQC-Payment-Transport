# KONGALI1720-PQC-Payment-Transport — Wiki (30 Halaman)

**Description:** Lab & harness verifikasi transport pembayaran PQC (X25519MLKEM768, ML-DSA-65/ECDSA P-256, ISO 20022 pacs.008, Merkle parity Python/Go, AnchorRegistry.sol).



01. [Gambaran Umum KONGALI1720](01-Gambaran-Umum) — TLS 1.3 hybrid X25519MLKEM768, dual-sign, pacs.008, Merkle parity, AnchorRegistry
02. [Arsitektur 5 Lapisan](02-Arsitektur-Lapisan) — Transport, identitas, skema, HSM signing, anchoring
03. [WSL2 Ubuntu 24.04](03-Lingkungan-WSL2) — ext4, prefix /opt/ossl35, Go, Python, Foundry
04. [Build OpenSSL 3.5 & liboqs](04-Build-OpenSSL35) — Prefix terpisah /opt/ossl35 tanpa menimpa sistem
05. [TLS 1.3 X25519MLKEM768](05-TLS13-Hybrid) — Mitigasi HNDL dengan X25519 + ML-KEM-768
06. [Dual-Signature ML-DSA-65/ECDSA](06-Dual-Signature) — Pemisahan identitas KEM dan verifikasi sertifikat
07. [Fixture 01 Hybrid-Only](07-Fixture-01-Hybrid) — Baseline TLS 1.3 hybrid, transport=hybrid
08. [Fixture 02 Campuran](08-Fixture-02-Campuran) — Negosiasi grup campuran & fallback terkontrol
09. [Fixture 03 Klasik-Only](09-Fixture-03-Klasik) — Deteksi klasik, harvest-risk=yes
10. [Fixture 04 Cert PQC + Klasik](10-Fixture-04-Negatif) — Negative test wajib FAIL
11. [Desain Entropi QRNG](11-QRNG-Entropi) — RCT/APT health check & DRBG seed
12. [Batas Kunci HSM](12-HSM-Signing) — Isolasi private key & rotasi terjadwal
13. [Threat Model PQC](13-Threat-Model) — HNDL, downgrade, stall, replay
14. [Profil ISO 20022 pacs.008](14-ISO20022-Pacs008) — MsgId, CreDtTm, UETR, IntrBkSttlmAmt
15. [Validasi UETR & ISO 4217](15-Validasi-Ketat) — Regex UUIDv4, mata uang, nominal > 0
16. [Suite Uji Negatif (Script 44)](16-Uji-Negatif-44) — Penolakan deterministik payload cacat
17. [Canonical Digest](17-Canonical-Digest) — Serialisasi deterministik SHA-256
18. [Merkle Batching](18-Merkle-Batching) — Pohon Merkle & inclusion proof
19. [Domain Separation SHA-256](19-Domain-Separation) — Prefix evm-testnet, btc-testnet, fabric-audit
20. [Python Merkle Verifier](20-Python-Merkle-41) — Self-test inclusion proof
21. [Go cmd/merkle-anchor](21-Go-Merkle-CLI) — CLI Go crypto/sha256
22. [Paritas Go vs Python](22-Paritas-43) — Cek kesamaan merkle_root_hex
23. [Audit Hyperledger Fabric](23-Fabric-Audit) — Ledger izin agregator bukti internal
24. [Kontrak AnchorRegistry.sol](24-AnchorRegistry) — AnchorRecord, BatchAnchored, verifyAnchor
25. [Foundry Test & Deploy](25-Foundry-Sepolia) — forge test, script 50 deploy Sepolia
26. [Kebersihan RPC & Key](26-Secret-Hygiene) — Isolasi SEPOLIA_RPC_URL & PRIVATE_KEY
27. [Roadmap 3 Fase](27-Pitch-Mitra) — Sandbox WSL2, Sepolia, Audit HSM
28. [GitHub Achievements](28-Achievements) — Quickdraw, Pull Shark, YOLO, Pair, Galaxy
29. [Discussions & Galaxy Brain](29-Discussions-QA) — pqc-qa.yml & markDiscussionCommentAsAnswer
30. [Rilis v0.1-lab & Audit](30-Rilis-v01-Lab) — Snapshot tag, release, sinkron main
