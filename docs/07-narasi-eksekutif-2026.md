# Narasi Eksekutif Mutakhir (Desember 2026) — KONGALI1720
**Repositori:** `https://github.com/kongali1720/KONGALI1720-PQC-Payment-Transport`

## Ringkasan Posisi Teknis
Transisi menuju kriptografi pasca-kuantum (*Post-Quantum Cryptography* / PQC) pada jalur pembayaran tidak dapat diselesaikan dengan mengganti satu pustaka di tepi jaringan. **KONGALI1720** memperlakukan modernisasi transport sebagai sistem berlapis yang terukur:

1. **Transport Terverifikasi (`X25519MLKEM768`)**: Menutup ancaman *harvest-now, decrypt-later* pada sesi TLS 1.3 melalui *harness* uji di WSL2 (`OpenSSL 3.5` di `/opt/ossl35`, Go, dan Python) dengan pemisahan tegas antara *hybrid*, *downgrade* berlabel `harvest-risk=yes`, dan penolakan otentikasi yang tidak memenuhi syarat (`01`–`04`).
2. **Batas Kepercayaan Kunci & Dual-Signing**: Memisahkan identitas *key exchange* dari otentikasi sertifikat (`ML-DSA-65` + `ECDSA P-256`) serta mendefinisikan alur `QRNG -> HSM -> signing` agar *private key* tetap berada di dalam *boundary* yang diaudit.
3. **Integritas Pesan ISO 20022 `pacs.008`**: Menegakkan validasi ketat (`UETR`, kode mata uang ISO 4217, nominal positif, dan `MsgId`) sebelum *canonical digest* masuk ke *batching* penyelesaian.
4. **Anchoring Pasca-Penyelesaian (Bukan Pengganti Transport)**: Menghitung *Merkle root* lintas Python & Go dengan *domain separation* (`evm-testnet`, `btc-testnet`, `fabric-audit`), memverifikasi *inclusion proof*, dan menyiapkan *anchor* ke *testnet* via `contracts/AnchorRegistry.sol` serta Foundry.

## Batasan Jujur & Kesiapan Operasional
- Repo ini adalah **laboratorium & harness verifikasi**, bukan klaim sertifikasi produksi atau persetujuan *scheme* jaringan pembayaran.
- Seluruh *anchor* on-chain ditargetkan ke *testnet* terlebih dahulu dengan pemisahan kredensial ketat (`SEPOLIA_RPC_URL`, `PRIVATE_KEY` di *environment* lokal).
