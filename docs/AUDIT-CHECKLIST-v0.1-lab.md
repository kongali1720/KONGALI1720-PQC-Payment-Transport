# Checklist Audit Rilis v0.1-lab

- [ ] Prefix `/opt/ossl35` terisolasi dari OpenSSL sistem.
- [ ] Matriks *fixture* `01`–`04` terdokumentasi (`04-cert-pqc-grup-klasik` wajib *fail-closed*).
- [ ] Suite uji negatif `pacs.008` (`scripts/44-test-pacs008-negative.py`) lulus.
- [ ] Paritas *Merkle batch root* Python & Go terverifikasi (`scripts/43-check-merkle-parity.py`).
- [ ] *Mirror* 30 halaman Wiki di `docs/wiki-30/` lengkap (`Home.md` & `_Sidebar.md`).
- [ ] Diskusi Q&A `#9` & `#10` berstatus `isAnswered=true`.
- [ ] Tag & *release* `v0.1-lab` sinkron dengan `origin/main`.
