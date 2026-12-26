# 5. TLS 1.3 X25519MLKEM768 — Kombinasi KEM & Mitigasi HNDL

**Ringkasan:** Mitigasi HNDL dengan X25519 + ML-KEM-768.

## Penjelasan Teknis & Kontrak

Pertukaran kunci hybrid menggabungkan X25519 (klasik) dan ML-KEM-768 (post-quantum) pada TLS 1.3. Shared secret akhir diturunkan dari kedua komponen sehingga serangan Harvest-Now-Decrypt-Later membutuhkan pemecahan kedua sisi.

- **Invarian & Batas:** Invariant utama: sesi uji yang diklaim hybrid harus memverifikasi grup hasil negosiasi secara eksplisit, bukan hanya mengandalkan konfigurasi awal klien.

## Diagram Alur

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: ClientHello (groups: X25519MLKEM768)
    S-->>C: ServerHello + KeyShare (X25519MLKEM768)
    C->>S: Finished (HKDF combined secret)
```

## Perintah Verifikasi (Lab)

```bash
sed -n '1,120p' servers/fixtures/01-hybrid-only.sh
```

## Rujukan Repositori & Artefak

- `servers/fixtures/01-hybrid-only.sh`
- `clients/python/client.py`

## Failure Mode, Gejala & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Gejala / Risiko** | Peer menawar grup klasik dan koneksi tetap terbuka karena tidak ada policy pinning. |
| **Mitigasi praktis** | Tolak negosiasi di luar allowlist grup dan catat negotiated_group di log. |

## Batas Cakupan

Dokumentasi ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
