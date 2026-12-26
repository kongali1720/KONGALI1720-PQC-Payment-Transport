# 8. Fixture 02 Campuran — Negosiasi Grup Campuran & Fallback Terkontrol

**Ringkasan:** Negosiasi grup campuran & fallback terkontrol.

## Penjelasan Teknis

Fixture 02 memodelkan masa transisi antar-node yang memiliki tingkat dukungan PQC berbeda, memastikan fallback hanya terjadi pada batas kebijakan yang diizinkan di lab.

## Diagram Alur

```mermaid
flowchart LR
    F2["02-campuran.sh"] --> CHK["Allowed Profile Check"] --> OUT["Controlled Pass / Audit Log"]
```

## Rujukan Repositori & Artefak

- `servers/fixtures/02-campuran.sh`

## Failure Mode & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Risiko utama** | Fallback terbuka ke cipher/grup usang di luar daftar transisi. |
| **Mitigasi praktis** | Gunakan allowlist eksplisit dan catat profil aktual yang dinegosiasikan. |

## Batas Cakupan

Dokumen ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
