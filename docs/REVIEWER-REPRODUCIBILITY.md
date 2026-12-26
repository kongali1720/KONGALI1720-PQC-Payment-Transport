# Checklist Reprodusibilitas Reviewer (`v0.1-lab`)

1. **Verifikasi Repo & Tag:** pastikan berada di `main` yang sinkron dengan `origin/main` dan cek *tag* `v0.1-lab`.
2. **Preflight & Fail-Closed Guard:** jalankan `bash scripts/90-preflight-audit.sh` dan pastikan `scripts/env.sh` menolak prefix `/opt/ossl35` yang tidak valid.
3. **Matriks Fixture 01–04:** uji *baseline hybrid* (`01`), transisi (`02`), pembanding klasik (`03`, berlabel `harvest-risk=yes`), dan mismatch PQC + klasik (`04`, wajib *fail-closed*).
4. **Validasi Negatif `pacs.008`:** jalankan suite uji negatif (`scripts/44-test-pacs008-negative.py`) dan pastikan payload cacat keluar dengan kode non-zero.
5. **Paritas Merkle & Kontrak:** bandingkan `merkle_root_hex` Python vs Go, lalu jalankan `forge test` di lingkungan uji.
