# Ruang Lingkup & Batasan Keamanan
1. **In-Scope**:
   - Uji *key exchange* hybrid TLS 1.3 (`X25519MLKEM768`) pada klien lab.
   - Uji verifikasi sertifikat & otentikasi dual-signature (`ML-DSA-65` + `ECDSA P-256`).
   - Matriks *fixture* `01-hybrid-only`, `02-campuran`, `03-klasik-only`, dan `04-cert-pqc-grup-klasik`.
2. **Out-of-Scope**:
   - Modifikasi langsung *gateway* pembayaran aktif (QRIS, EDC, SWIFT/UnionPay).
   - Penerbitan sertifikat CA publik atau kunci *signing* produksi.
