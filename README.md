<p align="center">
<img src="https://raw.githubusercontent.com/kongali1720/KongWallet-Payment-Gateway-API/main/kop_surat.jpg" width="100%">
</p>

<p align="center">
  <img src="https://raw.githubusercontent.com/kongali1720/kongali1720/main/kongali1720-github-profile-banner.png" width="100%" alt="KONGALI1720 Cybersecurity and Engineering Banner">
</p>

<div align="center">

# KONGALI1720

### Pengerasan Transport Layer Pembayaran Menuju Pasca-Kuantum

**Harness uji handshake TLS 1.3 hybrid PQC — X25519MLKEM768 — dengan otentikasi dual-signature ML-DSA-65 + ECDSA P-256, dijalankan di lab WSL2.**

<br>

<img src="https://img.shields.io/badge/OpenSSL-3.5.0-721412?style=for-the-badge&logo=openssl&logoColor=white" alt="OpenSSL 3.5.0">
<img src="https://img.shields.io/badge/TLS_1.3-HYBRID-2E7D32?style=for-the-badge&logo=letsencrypt&logoColor=white" alt="TLS 1.3 Hybrid">
<img src="https://img.shields.io/badge/ML--KEM--768-X25519-1B5E20?style=for-the-badge" alt="ML-KEM-768">
<img src="https://img.shields.io/badge/ML--DSA--65-DUAL_SIGN-4A148C?style=for-the-badge" alt="ML-DSA-65">
<br>
<img src="https://img.shields.io/badge/WSL2-Ubuntu_24.04-E95420?style=for-the-badge&logo=ubuntu&logoColor=white" alt="WSL2 Ubuntu">
<img src="https://img.shields.io/badge/Go-1.25-00ADD8?style=for-the-badge&logo=go&logoColor=white" alt="Go 1.25">
<img src="https://img.shields.io/badge/Python-3.12-3776AB?style=for-the-badge&logo=python&logoColor=white" alt="Python 3.12">
<img src="https://img.shields.io/badge/License-MIT-yellow?style=for-the-badge" alt="MIT">
<br>
<img src="https://img.shields.io/badge/Status-RESEARCH-BF8700?style=for-the-badge" alt="Status Research">
<img src="https://img.shields.io/badge/Scope-CLIENT_ONLY-455A64?style=for-the-badge" alt="Scope Client Only">
<img src="https://img.shields.io/badge/Made_in-Indonesia-CE1126?style=for-the-badge" alt="Made in Indonesia">

<br>

<img src="https://img.shields.io/badge/Quickdraw-1F6FEB?style=for-the-badge&logo=github&logoColor=white" alt="Quickdraw">
<img src="https://img.shields.io/badge/Pull_Shark-8957E5?style=for-the-badge&logo=github&logoColor=white" alt="Pull Shark">
<img src="https://img.shields.io/badge/YOLO-D29922?style=for-the-badge&logo=github&logoColor=white" alt="YOLO">
<img src="https://img.shields.io/badge/Pair_Extraordinaire-238636?style=for-the-badge&logo=github&logoColor=white" alt="Pair Extraordinaire">
<img src="https://img.shields.io/badge/Starstruck-BF8700?style=for-the-badge&logo=github&logoColor=white" alt="Starstruck">
<img src="https://img.shields.io/badge/Galaxy_Brain-8250DF?style=for-the-badge&logo=github&logoColor=white" alt="Galaxy Brain">
<img src="https://img.shields.io/badge/Public_Sponsor-DB61A2?style=for-the-badge&logo=githubsponsors&logoColor=white" alt="Public Sponsor">

</div>

---

> **Status: riset.** Ini harness uji, bukan pustaka produksi. Tidak ada perubahan pada server pembayaran mana pun. Semua kunci dibuat lokal dan dibuang.

## Daftar Isi

- [Kenapa](#kenapa)
- [Ruang Lingkup](#ruang-lingkup)
- [Arsitektur Uji](#arsitektur-uji)
- [Mulai Cepat](#mulai-cepat)
- [Test Matrix](#test-matrix)
- [Kebijakan Fallback](#kebijakan-fallback)
- [Achievements](#achievements)
- [Roadmap](#roadmap)
- [Kontribusi](#kontribusi)
- [Lisensi](#lisensi)

## Kenapa

Transisi ke kriptografi pasca-kuantum pada jalur pembayaran punya dua masalah yang sering tertukar:

1. **Key exchange** — rekaman lalu lintas hari ini bisa didekripsi di masa depan oleh komputer kuantum (*harvest now, decrypt later*).
2. **Otentikasi** — tanda tangan sertifikat. Kalau ini tidak dimigrasi, penyerang dengan kemampuan kuantum bisa memalsukan identitas endpoint.

Masalah (1) sudah bisa ditutup hari ini dengan hybrid ML-KEM. Masalah (2) belum bisa ditutup penuh karena jalur sertifikasi publik masih ECDSA, tetapi bisa **diuji** dengan sertifikat dual-signature.

Repo ini menguji keduanya, terpisah, dengan hasil yang bisa dibuktikan lulus atau gagal.

## Narasi Mutakhir (Desember 2026)
Pada fase mutakhir **KONGALI1720**, pengerasan jalur pembayaran diposisikan sebagai **arsitektur pembuktian berlapis**, bukan sekadar label kepatuhan:
- **Kanal dulu, klaim belakangan**: `X25519MLKEM768` diuji lewat *fixture* `01`–`04` agar *downgrade* klasik (`harvest-risk=yes`) dan kegagalan otentikasi tidak pernah lolos diam-diam.
- **Kontrak data sebelum *commit***: ISO 20022 `pacs.008` divalidasi ketat (`UETR`, mata uang, nominal) sebelum *digest* kanonis dirangkum menjadi *Merkle root* dengan paritas Python & Go.
- **Bukti deteksi terpisah dari pencegahan**: `AnchorRegistry.sol` dan *inclusion proof* memperkuat audit pasca-penyelesaian di *testnet*, sementara batas HSM & kebijakan *fallback* menjaga kendali operasional.

Lihat ringkasan lengkap di [docs/07-narasi-eksekutif-2026.md](docs/07-narasi-eksekutif-2026.md).

## Ruang Lingkup

| Termasuk | Tidak termasuk |
|---|---|
| Klien OpenSSL 3.5, Go 1.25, Python oqs | Perubahan server produksi |
| Sertifikat uji dual-signature | Sertifikat ber-CA publik |
| Test matrix hybrid / campuran / klasik | Integrasi HSM |
| Log handshake ter-normalisasi | Pesan ISO 20022 |

## Arsitektur Uji

```mermaid
flowchart LR
    A[Klien<br/>hybrid forced] -->|ClientHello<br/>X25519MLKEM768| B{Server fixture}
    B -->|hybrid-only| C[LULUS<br/>tidak ada fallback]
    B -->|campuran| D[LULUS<br/>tandai sesi hybrid]
    B -->|klasik-only| E[LULUS dengan catatan<br/>sesi ditandai turun]
    B -->|cert PQC + grup klasik| F[GAGAL<br/>otentikasi tidak hybrid]
    C --> G[(logs/)]
    D --> G
    E --> G
    F --> G
```

## Mulai Cepat

```bash
make build     # build OpenSSL 3.5 ke /opt/ossl35
make verify    # gate: gagal kalau X25519MLKEM768 tidak ada
make certs     # sertifikat uji dual-signature
make matrix    # jalankan seluruh test matrix
```

`make verify` adalah kontrak repo ini. Kalau gagal, tidak ada hasil uji yang sah — biasanya karena `openssl` polos di PATH masih 3.0.x.

## Test Matrix

| # | Fixture | Ekspektasi | Arti |
|---|---|---|---|
| 1 | hybrid-only | Lulus | Baseline |
| 2 | campuran | Lulus + tanda `hybrid` | Jalur realistis |
| 3 | klasik-only | Lulus + tanda `downgrade` | Kompatibilitas |
| 4 | cert PQC, grup klasik | Gagal | Otentikasi belum hybrid |

## Kebijakan Fallback

- Sesi hybrid: `transport=hybrid`, aman untuk data jangka panjang.
- Sesi turun: `transport=classic`, tandai `harvest-risk=yes`.
- Fallback hanya boleh ke X25519, tidak pernah ke RSA key exchange.
- Fixture 4 wajib gagal. Kalau lulus, berarti ada yang salah pada verifikasi sertifikat.

## Achievements

Repo ini disusun supaya tiap badge di atas bisa diraih dengan kontribusi nyata. Panduan langkah per langkah ada di [ACHIEVEMENTS.md](ACHIEVEMENTS.md), dan pembantunya:

```bash
bash scripts/30-achievements.sh quickdraw
bash scripts/30-achievements.sh pull-shark
bash scripts/30-achievements.sh yolo
bash scripts/30-achievements.sh pair
```

## Roadmap

- [x] Kerangka repo, gate build, test matrix
- [ ] `10-gen-certs.sh` — sertifikat dual-signature ML-DSA-65 + ECDSA P-256
- [ ] Klien OpenSSL, Go, Python
- [ ] QRNG → HSM → signing + threat model
- [ ] ISO 20022 `pacs.008` + sandbox SWIFT/Visa
- [ ] Anchoring Fabric → hash ke Ethereum/Bitcoin

## Kontribusi

Lihat [CONTRIBUTING.md](CONTRIBUTING.md). PR kecil dan terfokus lebih cepat di-merge.

## Lisensi

MIT — lihat [LICENSE](LICENSE).

---

## ☕ Support the Project

If this project has helped your research, learning, or security operations, consider supporting its continued development.

<div align="center">

<a href="https://www.paypal.com/paypalme/bungtempong99">
<img src="https://img.shields.io/badge/☕-Support_Development-FFDD00?style=for-the-badge&logo=buymeacoffee&logoColor=000000">
</a>

</div>

Your support helps sustain development, improve documentation,
maintain existing projects, build new tools, and dedicate more time
to open-source work.

---

<div align="center">

### BUILD · SECURE · ANALYZE · INNOVATE

**KONGALI1720 — Open Source Ecosystem**

</div>

## Visual Referensi

![KONGALI1720 PQC Payment Transport](assets/PQC-image.jpeg)
