# 8. Fixture 02 Campuran — Negosiasi Grup Campuran & Fallback Terkontrol

**Ringkasan:** Negosiasi grup campuran & fallback terkontrol.

## Penjelasan Teknis & Kontrak

Fixture 02 memodelkan transisi antar-endpoint yang memiliki dukungan PQC berbeda. Fokusnya menguji apakah fallback hanya terjadi pada daftar kandidat yang diizinkan dan tercatat di log audit.

- **Invarian & Batas:** Invariant utama: fallback tidak boleh melewati batas versi TLS atau menurunkan ke cipher yang dilarang kebijakan.

## Diagram Alur

```mermaid
flowchart LR
    REQ["Client Groups"] --> POL["Transition Allowlist"] --> SEL["Selected Group"] --> LOG["Audit Telemetry"]
```

## Perintah Verifikasi (Lab)

```bash
sed -n '1,120p' servers/fixtures/02-campuran.sh
```

## Rujukan Repositori & Artefak

- `servers/fixtures/02-campuran.sh`

## Failure Mode, Gejala & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Gejala / Risiko** | Endpoint memilih profil legacy tanpa peringatan di artefak uji. |
| **Mitigasi praktis** | Tambahkan assertion terhadap grup terpilih dan tandai sesi transisi secara eksplisit. |

## Batas Cakupan

Dokumentasi ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
