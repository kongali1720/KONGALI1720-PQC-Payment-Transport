# 26. Kebersihan RPC & Key — Isolasi SEPOLIA_RPC_URL & PRIVATE_KEY

**Ringkasan:** Isolasi SEPOLIA_RPC_URL & PRIVATE_KEY.

## Penjelasan Teknis

Aturan kebersihan kredensial: SEPOLIA_RPC_URL, API key, dan PRIVATE_KEY wajib berada di luar Git (env lokal/secret manager) dan tidak boleh tercetak di log CI atau tangkapan layar.

## Diagram Alur

```mermaid
flowchart LR
    ENV[".env / Secret Store"] --> MASK["Log Redaction"] --> GIT["Clean Repo (No Secrets)"]
```

## Rujukan Repositori & Artefak

- `SECURITY.md`
- `.gitignore`

## Failure Mode & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Risiko utama** | Key uji atau URL RPC privat ikut ter-push ke commit publik. |
| **Mitigasi praktis** | Gunakan akun khusus testnet, rotasi segera bila terekspos, dan audit diff. |

## Batas Cakupan

Dokumen ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
