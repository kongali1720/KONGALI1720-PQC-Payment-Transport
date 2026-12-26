# KONGALI1720-PQC-Payment-Transport — Wiki

**Description:** Laboratorium dan *harness* verifikasi pengerasan *transport layer* pembayaran berbasis kriptografi pasca-kuantum (PQC), mencakup TLS 1.3 *hybrid* (`X25519MLKEM768`), *dual-signature* (`ML-DSA-65` + `ECDSA P-256`), validasi ketat ISO 20022 `pacs.008`, paritas Merkle *batch root* Python & Go, serta draf *anchoring* `AnchorRegistry.sol` di *testnet*.

## Ringkasan Narasi

Repositori ini memisahkan pembuktian teknis di lingkungan WSL2 (Ubuntu 24.04) dari klaim kesiapan produksi. Setiap halaman di bawah merangkum tujuan desain, invarian, perintah verifikasi, *failure mode* umum, dan mitigasi praktis agar mudah diaudit oleh tim *engineering* maupun mitra.

```mermaid
flowchart TD
    T["TLS 1.3 Hybrid (X25519MLKEM768)"] --> I["Dual-Signature (ML-DSA-65 + ECDSA P-256)"]
    I --> S["ISO 20022 pacs.008 Validation"]
    S --> M["Merkle Batch Root (Python & Go Parity)"]
    M --> A["AnchorRegistry.sol (Testnet Draft)"]
```

## Daftar 28 Halaman Wiki

1. [1. Gambaran Umum KONGALI1720 — Kontrak Lab v0.1-lab & Batas Klaim](01-Gambaran-Umum) — TLS 1.3 hybrid X25519MLKEM768, dual-sign, pacs.008, Merkle parity, AnchorRegistry
2. [2. Arsitektur 5 Lapisan — Batas Kepercayaan & Fail-Closed Pipeline](02-Arsitektur-Lapisan) — Transport, identitas, skema, HSM signing, anchoring
3. [3. WSL2 Ubuntu 24.04 — Filesystem ext4, Toolchain & Isolasi Prefix](03-Lingkungan-WSL2) — ext4, prefix /opt/ossl35, Go, Python, Foundry
4. [4. Build OpenSSL 3.5 & liboqs — Prefix Terisolasi /opt/ossl35](04-Build-OpenSSL35) — Prefix terpisah /opt/ossl35 tanpa menimpa sistem
5. [5. TLS 1.3 X25519MLKEM768 — Kombinasi KEM & Mitigasi HNDL](05-TLS13-Hybrid) — Mitigasi HNDL dengan X25519 + ML-KEM-768
6. [6. Dual-Signature ML-DSA-65/ECDSA — Pemisahan Identitas & Overhead](06-Dual-Signature) — Pemisahan identitas KEM dan verifikasi sertifikat
7. [7. Fixture 01 Hybrid-Only — Baseline Wajib transport=hybrid](07-Fixture-01-Hybrid) — Baseline TLS 1.3 hybrid, transport=hybrid
8. [8. Fixture 02 Campuran — Negosiasi Grup Campuran & Fallback Terkontrol](08-Fixture-02-Campuran) — Negosiasi grup campuran & fallback terkontrol
9. [9. Fixture 03 Klasik-Only — Baseline Komparasi & harvest-risk=yes](09-Fixture-03-Klasik) — Deteksi klasik, harvest-risk=yes
10. [10. Fixture 04 Cert PQC + Klasik — Negative Test Wajib FAIL](10-Fixture-04-Negatif) — Negative test wajib FAIL
11. [11. Desain Entropi QRNG — Health Check RCT/APT & Seeding DRBG](11-QRNG-Entropi) — RCT/APT health check & DRBG seed
12. [12. Batas Kunci HSM — Isolasi Private Key & Rotasi Terjadwal](12-HSM-Signing) — Isolasi private key & rotasi terjadwal
13. [13. Threat Model PQC — HNDL, Downgrade, Stall & Replay](13-Threat-Model) — HNDL, downgrade, stall, replay
14. [14. Profil ISO 20022 pacs.008 — Field Kritis & Batas Sandbox](14-ISO20022-Pacs008) — MsgId, CreDtTm, UETR, IntrBkSttlmAmt
15. [15. Validasi UETR & ISO 4217 — Regex UUIDv4, Mata Uang & Nominal](15-Validasi-Ketat) — Regex UUIDv4, mata uang, nominal > 0
16. [16. Suite Uji Negatif (Script 44) — Penolakan Deterministik Payload Cacat](16-Uji-Negatif-44) — Penolakan deterministik payload cacat
17. [17. Canonical Digest — Serialisasi Deterministik SHA-256](17-Canonical-Digest) — Serialisasi deterministik SHA-256
18. [18. Merkle Batching — Struktur Pohon, Padding & Inclusion Proof](18-Merkle-Batching) — Pohon Merkle & inclusion proof
19. [19. Domain Separation SHA-256 — Prefix Konteks Lintas Jaringan](19-Domain-Separation) — Prefix evm-testnet, btc-testnet, fabric-audit
20. [20. Python Merkle Verifier — Pembangunan Pohon & Self-Test Proof](20-Python-Merkle-41) — Self-test inclusion proof
21. [21. Go cmd/merkle-anchor — CLI Verifikasi Batch Berbasis crypto/sha256](21-Go-Merkle-CLI) — CLI Go crypto/sha256
22. [22. Paritas Go vs Python — Validasi Kesamaan merkle_root_hex](22-Paritas-43) — Cek kesamaan merkle_root_hex
23. [23. Audit Hyperledger Fabric — Ledger Izin Agregasi Bukti Internal](23-Fabric-Audit) — Ledger izin agregator bukti internal
24. [24. Kontrak AnchorRegistry.sol — Skema Komitmen & Verifikasi](24-AnchorRegistry) — AnchorRecord, BatchAnchored, verifyAnchor
25. [25. Foundry Test & Deploy — forge test & Alur Uji Sepolia](25-Foundry-Sepolia) — forge test, script 50 deploy Sepolia
26. [26. Kebersihan RPC & Key — Isolasi SEPOLIA_RPC_URL & PRIVATE_KEY](26-Secret-Hygiene) — Isolasi SEPOLIA_RPC_URL & PRIVATE_KEY
27. [27. Roadmap 3 Fase — Sandbox WSL2, Sepolia & Audit HSM](27-Roadmap-3-Fase) — Sandbox WSL2, Sepolia, Audit HSM
28. [28. Rilis v0.1-lab & Audit Akhir — Freeze Snapshot, Tag & Sinkronisasi](28-Rilis-v01-Lab-Audit) — Mengunci snapshot laboratorium v0.1-lab dengan catatan rilis, tag, dan status sinkronisasi cabang utama
