# 20. Python Merkle Verifier — Pembangunan Pohon & Self-Test Proof

**Ringkasan:** Self-test inclusion proof.

## Penjelasan Teknis & Kontrak

Referensi implementasi Python untuk membangun pohon Merkle, mengeluarkan merkle_root_hex, dan memverifikasi inclusion proof secara deterministik pada uji lab.

- **Invarian & Batas:** Invariant utama: normalisasi hex (lowercase, tanpa prefix saat komparasi internal) konsisten di seluruh fungsi.

## Diagram Alur

```mermaid
flowchart LR
    LEAVES["Leaves"] --> BUILD["Build Merkle Tree"] --> PROOF["Verify Inclusion Proof"]
```

## Perintah Verifikasi (Lab)

```bash
python3 --version
```

## Rujukan Repositori & Artefak

- `docs/06-merkle-batch-anchoring.md`

## Failure Mode, Gejala & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Gejala / Risiko** | Campuran uppercase/lowercase hex atau byte order memicu kegagalan proof palsu. |
| **Mitigasi praktis** | Gunakan helper normalisasi tunggal dan sertakan unit self-test. |

## Batas Cakupan

Dokumentasi ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
