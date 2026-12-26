# 26. Kebersihan RPC & Key — Isolasi SEPOLIA_RPC_URL & PRIVATE_KEY

**Ringkasan:** Isolasi SEPOLIA_RPC_URL & PRIVATE_KEY.

## Penjelasan Teknis & Kontrak

Kebijakan operasional untuk menjaga SEPOLIA_RPC_URL, API key, dan PRIVATE_KEY di luar riwayat Git, log CI, serta tangkapan layar terminal.

- **Invarian & Batas:** Invariant utama: zero-secret in tracked files; rotasi segera dilakukan jika kredensial uji sempat terekspos.

## Diagram Alur

```mermaid
flowchart LR
    LOCAL[".env / Vault (Ignored)"] --> MASK["Redacted Logs"] --> GIT["Tracked Repo (Clean)"]
```

## Perintah Verifikasi (Lab)

```bash
git grep -nE 'PRIVATE_KEY|SEPOLIA_RPC_URL' || true
```

## Rujukan Repositori & Artefak

- `SECURITY.md`
- `.gitignore`

## Failure Mode, Gejala & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Gejala / Risiko** | Kunci testnet atau endpoint privat terbawa ke commit/issue publik. |
| **Mitigasi praktis** | Gunakan akun khusus lab, .gitignore ketat, dan audit diff sebelum push. |

## Batas Cakupan

Dokumentasi ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
