# 7. Fixture 01 Hybrid-Only — Baseline Wajib transport=hybrid

**Ringkasan:** Baseline TLS 1.3 hybrid, transport=hybrid.

## Penjelasan Teknis & Kontrak

Fixture 01 mengunci jalur wajib: server dan klien dipaksa menggunakan X25519MLKEM768 dengan profil sertifikat yang sesuai. Ini menjadi acuan regresi pertama sebelum menguji skenario campuran atau negatif.

- **Invarian & Batas:** Invariant utama: kegagalan pada fixture 01 memblokir seluruh interpretasi kelulusan v0.1-lab.

## Diagram Alur

```mermaid
flowchart LR
    ENV["env.sh OK"] --> F1["01-hybrid-only.sh"] --> VER["Verify Negotiated Group"] --> PASS["transport=hybrid (EXIT 0)"]
```

## Perintah Verifikasi (Lab)

```bash
bash scripts/20-run-matrix.sh --only 01 2>&1 || true
```

## Rujukan Repositori & Artefak

- `servers/fixtures/01-hybrid-only.sh`
- `scripts/20-run-matrix.sh`

## Failure Mode, Gejala & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Gejala / Risiko** | Exit non-zero karena port bentrok atau direktori cert lab belum digenerate. |
| **Mitigasi praktis** | Gunakan port ephemeral/terisolasi per run dan bersihkan proses residual sebelum eksekusi. |

## Batas Cakupan

Dokumentasi ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
