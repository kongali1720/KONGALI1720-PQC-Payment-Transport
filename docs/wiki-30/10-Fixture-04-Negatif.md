# 10. Fixture 04 Cert PQC + Klasik

*Negative test* wajib gagal (*fail-closed*) saat sertifikat PQC dipasangkan dengan grup klasik.

## Alur Ringkas

```mermaid
flowchart LR
    A["Input Lab (WSL2)"] --> B["Validasi & Guard"]
    B --> C["Artefak / Bukti v0.1-lab"]
```

## Rujukan Repositori
- Berkas terkait: `servers/fixtures/04-cert-pqc-grup-klasik.sh, scripts/20-run-matrix.sh`

## Failure Mode Umum & Mitigasi
- **Risiko:** Harness memperlakukan penolakan koneksi sebagai *error* CI yang tidak terbedakan.
- **Mitigasi:** Bedakan *expected reject* (exit code valid untuk kasus 04) dari *unexpected crash*.

## Batas Cakupan
Dokumentasi ini merujuk pada snapshot `v0.1-lab` untuk keperluan verifikasi teknis dan bukan klaim sertifikasi produksi.
