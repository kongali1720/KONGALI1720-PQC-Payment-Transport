# 9. Fixture 03 Klasik-Only — Baseline Komparasi & harvest-risk=yes

**Ringkasan:** Deteksi klasik, harvest-risk=yes.

## Penjelasan Teknis & Kontrak

Fixture 03 menyediakan pembanding kuantitatif (latency, ukuran handshake, CPU) menggunakan grup klasik. Tujuannya memberi konteks biaya migrasi PQC tanpa menyamarkan risiko kriptanalisis masa depan.

- **Invarian & Batas:** Invariant utama: seluruh output fixture 03 wajib membawa penanda harvest-risk=yes agar tidak tercampur dengan hasil PQC.

## Diagram Alur

```mermaid
flowchart LR
    F3["03-klasik-only.sh"] --> BENCH["Latency / Bytes"] --> MARK["harvest-risk=yes"]
```

## Perintah Verifikasi (Lab)

```bash
sed -n '1,120p' servers/fixtures/03-klasik-only.sh
```

## Rujukan Repositori & Artefak

- `servers/fixtures/03-klasik-only.sh`

## Failure Mode, Gejala & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Gejala / Risiko** | Metrik klasik dikutip di deck/laporan seolah setara dengan proteksi HNDL. |
| **Mitigasi praktis** | Pisahkan tabel benchmark klasik dan hybrid di ringkasan rilis. |

## Batas Cakupan

Dokumentasi ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
