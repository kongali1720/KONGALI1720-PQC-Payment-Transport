# KONGALI1720-PQC-Payment-Transport — Wiki

Laboratorium dan *harness* verifikasi pengerasan *transport layer* pembayaran berbasis PQC (`v0.1-lab`): TLS 1.3 *hybrid* (`X25519MLKEM768`), *dual-signature* (`ML-DSA-65` + `ECDSA P-256`), validasi ISO 20022 `pacs.008`, paritas Merkle Python & Go, serta draf `AnchorRegistry.sol`.

```mermaid
flowchart TD
    T["TLS 1.3 Hybrid (X25519MLKEM768)"] --> I["Dual-Signature (ML-DSA-65 + ECDSA P-256)"]
    I --> S["ISO 20022 pacs.008 Validation"]
    S --> M["Merkle Batch Root (Python & Go Parity)"]
    M --> A["AnchorRegistry.sol (Testnet Draft)"]
```

## Daftar 28 Halaman Wiki
- [1. Gambaran Umum KONGALI1720](01-Gambaran-Umum) — TLS 1.3 hybrid X25519MLKEM768, dual-signature, ISO 20022 pacs.008, paritas Merkle, dan draf AnchorRegistry.
- [2. Arsitektur 5 Lapisan](02-Arsitektur-Lapisan) — Transport TLS 1.3 hybrid, identitas dual-signature, validasi skema pacs.008, penandatanganan HSM, dan anchoring batch.
- [3. WSL2 Ubuntu 24.04](03-Lingkungan-WSL2) — Menjalankan harness di filesystem ext4 WSL2 dengan Go, Python, Foundry, dan prefix terisolasi `/opt/ossl35`.
- [4. Build OpenSSL 3.5 & liboqs](04-Build-OpenSSL35) — Kompilasi OpenSSL 3.5 dan `liboqs` ke `/opt/ossl35` tanpa menimpa paket OpenSSL bawaan OS.
- [5. TLS 1.3 X25519MLKEM768](05-TLS13-Hybrid) — Menggabungkan pertukaran kunci klasik (`X25519`) dengan KEM pasca-kuantum (`ML-KEM-768`) untuk mitigasi HNDL.
- [6. Dual-Signature ML-DSA-65/ECDSA](06-Dual-Signature) — Memisahkan verifikasi sertifikat dan bukti autentikasi menggunakan `ML-DSA-65` + `ECDSA P-256` di lab.
- [7. Fixture 01 Hybrid-Only](07-Fixture-01-Hybrid) — Baseline wajib TLS 1.3 hybrid (`transport=hybrid`) untuk memastikan jalur PQC lulus konsisten.
- [8. Fixture 02 Campuran](08-Fixture-02-Campuran) — Skenario transisi dan negosiasi grup campuran dengan batas *fallback* yang dikontrol.
- [9. Fixture 03 Klasik-Only](09-Fixture-03-Klasik) — Acuan pembanding *latency* dan ukuran *handshake* klasik (`harvest-risk=yes`).
- [10. Fixture 04 Cert PQC + Klasik](10-Fixture-04-Negatif) — *Negative test* wajib gagal (*fail-closed*) saat sertifikat PQC dipasangkan dengan grup klasik.
- [11. Desain Entropi QRNG](11-QRNG-Entropi) — Pemeriksaan kesehatan entropi (RCT/APT) dan *seeding* DRBG pada simulasi laboratorium.
- [12. Batas Kunci HSM](12-HSM-Signing) — Isolasi *private key* dan kebijakan rotasi terjadwal; membedakan *mock* lab dari modul FIPS/HSM.
- [13. Threat Model PQC](13-Threat-Model) — Pemetaan ancaman HNDL, *downgrade*, *stall* koneksi, dan *replay* pada jalur pembayaran.
- [14. Profil ISO 20022 pacs.008](14-ISO20022-Pacs008) — Validasi struktur pesan transfer kredit (`MsgId`, `CreDtTm`, `UETR`, `IntrBkSttlmAmt`) sebelum audit.
- [15. Validasi UETR & ISO 4217](15-Validasi-Ketat) — Pengecekan format UUIDv4 UETR, kode mata uang ISO 4217, dan nominal lebih besar dari 0.
- [16. Suite Uji Negatif (Script 44)](16-Uji-Negatif-44) — Verifikasi penolakan deterministik terhadap payload cacat, hilang *field*, atau rusak *encoding*.
- [17. Canonical Digest](17-Canonical-Digest) — Serialisasi deterministik SHA-256 agar *whitespace* atau urutan atribut tidak mengubah *hash*.
- [18. Merkle Batching](18-Merkle-Batching) — Pengelompokan transaksi menjadi *batch root* dan pembuatan *inclusion proof*.
- [19. Domain Separation SHA-256](19-Domain-Separation) — Prefix domain terpisah (`evm-testnet`, `btc-testnet`, `fabric-audit`) agar bukti tidak lintas konteks.
- [20. Python Merkle Verifier](20-Python-Merkle-41) — Implementasi referensi pembangunan pohon Merkle dan *self-test inclusion proof* di Python.
- [21. Go cmd/merkle-anchor](21-Go-Merkle-CLI) — CLI Go (`crypto/sha256`) untuk menghitung dan memverifikasi *batch root* secara konsisten.
- [22. Paritas Go vs Python](22-Paritas-43) — Memastikan `merkle_root_hex` identik antara implementasi Python dan Go.
- [23. Audit Hyperledger Fabric](23-Fabric-Audit) — Pencatatan jejak audit *permissioned* untuk agregator bukti internal di luar *settlement* utama.
- [24. Kontrak AnchorRegistry.sol](24-AnchorRegistry) — Kontrak pencatat komitmen batch (`AnchorRecord`, `BatchAnchored`, `verifyAnchor`).
- [25. Foundry Test & Deploy](25-Foundry-Sepolia) — Pengujian unit (`forge test`) dan skrip *deployment* draf ke jaringan uji Sepolia.
- [26. Kebersihan RPC & Key](26-Secret-Hygiene) — Isolasi `SEPOLIA_RPC_URL` dan `PRIVATE_KEY` agar tidak pernah masuk riwayat Git.
- [27. Roadmap 3 Fase](27-Roadmap-3-Fase) — Tahapan terukur: Sandbox WSL2 (`v0.1-lab`), *testnet* Sepolia (`v0.2`), lalu audit HSM & kepatuhan.
- [28. Rilis v0.1-lab & Audit Akhir](28-Rilis-v01-Lab-Audit) — Mengunci *snapshot* laboratorium `v0.1-lab` dengan catatan rilis, *tag*, dan sinkronisasi `main`.
