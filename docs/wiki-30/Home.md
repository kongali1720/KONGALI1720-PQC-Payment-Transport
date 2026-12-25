# KONGALI1720-PQC-Payment-Transport — Wiki

**Description:** Laboratorium dan *harness* verifikasi pengerasan *transport layer* pembayaran berbasis kriptografi pasca-kuantum (*Post-Quantum Cryptography* / PQC), mencakup TLS 1.3 *hybrid* (`X25519MLKEM768`), *dual-signature* (`ML-DSA-65` + `ECDSA P-256`), validasi ketat ISO 20022 `pacs.008`, paritas *Merkle batch root* Python & Go, serta draf *anchoring* `AnchorRegistry.sol` di *testnet*.

```mermaid
flowchart LR
  A[WSL2 /opt/ossl35] --> B[TLS 1.3 X25519MLKEM768]
  B --> C[Dual-Sign ML-DSA-65 + ECDSA]
  C --> D[pacs.008 Strict Guard]
  D --> E[Merkle Parity Py & Go]
  E --> F[AnchorRegistry.sol Sepolia]
```

## Ringkasan Narasi
Repositori ini memisahkan pembuktian teknis di lingkungan **WSL2 (Ubuntu 24.04)** dari klaim kesiapan produksi. Setiap halaman di bawah merangkum tujuan desain, mekanisme verifikasi, *failure mode* umum, dan mitigasi praktis agar mudah diaudit oleh tim engineering maupun mitra.

## Daftar 30 Halaman Wiki
30. Rilis v0.1-lab & Audit Akhir — Mengunci snapshot laboratorium v0.1-lab dengan catatan rilis, tag, dan status sinkronisasi cabang utama.
