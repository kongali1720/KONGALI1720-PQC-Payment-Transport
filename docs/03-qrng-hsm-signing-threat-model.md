# Rantai QRNG -> HSM -> Signing & Threat Model
## Alur Kunci
1. **QRNG (Entropy Source)**: *seeding* awal & rotasi berkala; selalu di-*mix* dengan DRBG/CSPRNG internal modul.
2. **HSM (Boundary Kunci)**: *key generation* & *signing* (`ML-DSA-65` / `ECDSA P-256`) di dalam boundary; *private key* tidak pernah diekspor *plaintext*.
3. **Signing Policy**: pemisahan kunci sesi TLS vs kunci *payload* transaksi (ISO 20022 / *settlement*).

## Ancaman Utama
- **Harvest Now, Decrypt Later (HNDL)**: mitigasi di lapisan transport via `X25519MLKEM768`.
- **Entropy Bias / QRNG Stall**: *health check* kontinu + *fail-closed* jika *entropy* gagal validasi.
- **Downgrade / Auth Bypass**: *pinning* kebijakan + penolakan eksplisit pada `M-04`.
