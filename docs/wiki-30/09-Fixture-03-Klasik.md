# 9. Fixture 03 Klasik-Only — Baseline Komparasi & harvest-risk=yes

**Ringkasan:** Deteksi klasik, harvest-risk=yes.

## Penjelasan Teknis

Fixture 03 menyediakan baseline latency, CPU, dan ukuran paket klasik (X25519 / P-256) untuk membandingkan biaya hybrid PQC secara objektif, sambil menandai harvest-risk=yes pada laporan.

## Diagram Alur

```mermaid
flowchart LR
    F3["03-klasik-only.sh"] --> MET["Latency & Size Bench"] --> TAG["harvest-risk=yes"]
```

## Rujukan Repositori & Artefak

- `servers/fixtures/03-klasik-only.sh`

## Failure Mode & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Risiko utama** | Metrik klasik dipakai sebagai bukti keamanan jangka panjang. |
| **Mitigasi praktis** | Tandai hasil fixture 03 sebagai non-PQC benchmark di seluruh ringkasan. |

## Batas Cakupan

Dokumen ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
