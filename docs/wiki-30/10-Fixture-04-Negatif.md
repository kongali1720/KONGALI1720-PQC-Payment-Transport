# 10. Fixture 04 Cert PQC + Klasik — Negative Test Wajib FAIL

**Ringkasan:** Negative test wajib FAIL.

## Penjelasan Teknis

Fixture 04 menguji mismatch kebijakan: sertifikat profil PQC dipasangkan dengan grup klasik. Sistem wajib menolak koneksi (fail-closed) agar tidak terjadi downgrade diam-diam.

## Diagram Alur

```mermaid
flowchart LR
    F4["04-cert-pqc-grup-klasik.sh"] --> REJ["Handshake Rejected"] --> OK["Expected Fail-Closed (PASS)"]
```

## Rujukan Repositori & Artefak

- `servers/fixtures/04-cert-pqc-grup-klasik.sh`
- `scripts/20-run-matrix.sh`

## Failure Mode & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Risiko utama** | Runner menganggap koneksi ditolak sebagai bug skrip atau sebaliknya meloloskan mismatch. |
| **Mitigasi praktis** | Pisahkan exit code expected-reject dari crash proses di scripts/20-run-matrix.sh. |

## Batas Cakupan

Dokumen ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
