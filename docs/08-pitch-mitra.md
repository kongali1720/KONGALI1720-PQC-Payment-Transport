
Ringkasan Pitch Singkat untuk Mitra — KONGALI1720
Repositori: https://github.com/kongali1720/KONGALI1720-PQC-Payment-Transport

1. Masalah yang Diselesaikan
Jalur pembayaran lintas batas dan gateway menghadapi risiko harvest-now, decrypt-later di lapisan transport, ketidakjelasan verifikasi sertifikat saat transisi PQC, serta kurangnya jejak bukti batch yang terverifikasi lintas bahasa.

2. Pendekatan KONGALI1720
Transport Terukur: Harness TLS 1.3 hybrid (X25519MLKEM768) dengan matriks uji 01–04 yang memisahkan sesi hybrid, downgrade (harvest-risk=yes), dan kegagalan otentikasi.

Kontrak Pesan & Kunci: Validasi ketat ISO 20022 pacs.008 (UETR, ISO 4217, nominal positif) dipadukan dengan desain batas QRNG -> HSM -> signing.

Audit Pasca-Penyelesaian: Paritas Merkle root Python/Go, inclusion proof verifier, dan kontrak testnet AnchorRegistry.sol untuk non-repudiation.

3. Posisi Kerja Sama Pilot
Fase 1 (Sandbox / WSL2): Validasi handshake hybrid, dual-signing, dan digest pacs.008 tanpa menyentuh produksi.

Fase 2 (Testnet Anchoring): Uji batching Merkle & event BatchAnchored di testnet EVM/Fabric.

Fase 3 (Kesiapan Produksi): Audit HSM, kebijakan fallback fail-closed, dan sign-off kepatuhan mitra.
