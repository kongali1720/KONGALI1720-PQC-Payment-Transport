# 10. Fixture 04 Cert PQC + Klasik — Negative Test Wajib FAIL

**Ringkasan:** Negative test wajib FAIL.

## Penjelasan Teknis & Kontrak

Fixture 04 menyuntikkan mismatch kebijakan: sertifikat PQC dipasangkan dengan grup klasik. Harness memverifikasi bahwa stack menolak koneksi secara deterministik (fail-closed).

- **Invarian & Batas:** Invariant utama: koneksi yang berhasil pada fixture 04 adalah kegagalan keamanan kritis (FAIL).

## Diagram Alur

```mermaid
flowchart LR
    MM["PQC Cert + Classic Group"] --> HS["Handshake Attempt"] --> REJ["Reject / Alert"] --> OK["Expected Fail-Closed"]
```

## Perintah Verifikasi (Lab)

```bash
sed -n '1,120p' servers/fixtures/04-cert-pqc-grup-klasik.sh
```

## Rujukan Repositori & Artefak

- `servers/fixtures/04-cert-pqc-grup-klasik.sh`
- `scripts/20-run-matrix.sh`

## Failure Mode, Gejala & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Gejala / Risiko** | Runner menandai exit code penolakan sebagai error CI yang tidak dibedakan dari crash. |
| **Mitigasi praktis** | Gunakan pemetaan status expected-reject vs unexpected-error di scripts/20-run-matrix.sh. |

## Batas Cakupan

Dokumentasi ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
