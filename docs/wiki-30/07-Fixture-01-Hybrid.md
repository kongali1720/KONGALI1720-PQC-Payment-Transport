# 7. Fixture 01 Hybrid-Only — Baseline Wajib transport=hybrid

**Ringkasan:** Baseline TLS 1.3 hybrid, transport=hybrid.

## Penjelasan Teknis

Fixture 01 adalah gerbang kelulusan utama: memaksa negosiasi X25519MLKEM768 dan memverifikasi bahwa jalur hybrid dapat menyelesaikan handshake secara berulang dengan exit code 0.

## Diagram Alur

```mermaid
flowchart LR
    R["run-matrix.sh"] --> F1["01-hybrid-only.sh"] --> P["EXIT 0 (PASS)"]
```

## Rujukan Repositori & Artefak

- `servers/fixtures/01-hybrid-only.sh`
- `scripts/20-run-matrix.sh`

## Failure Mode & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Risiko utama** | Provider OQS tidak termuat sehingga uji gagal tanpa pesan diagnostik jelas. |
| **Mitigasi praktis** | Cetak env aktif (OPENSSL_MODULES, versi) di log uji sebelum memanggil s_client/server. |

## Batas Cakupan

Dokumen ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
