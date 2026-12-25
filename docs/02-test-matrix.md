# Test Matrix & Kriteria Lulus/Gagal
| ID | Fixture | Grup / Cert Klien | Ekspektasi | Tag Audit |
|---|---|---|---|---|
| M-01 | `01-hybrid-only` | `X25519MLKEM768` | PASS | `transport=hybrid` |
| M-02 | `02-campuran` | `X25519MLKEM768:X25519` | PASS | `transport=hybrid` |
| M-03 | `03-klasik-only` | `X25519` | PASS (downgrade) | `transport=classic harvest-risk=yes` |
| M-04 | `04-cert-pqc-grup-klasik` | `X25519` + CA PQC | FAIL (wajib gagal) | `auth-not-hybrid` |
