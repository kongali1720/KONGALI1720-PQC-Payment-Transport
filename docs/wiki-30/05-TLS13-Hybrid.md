# 5. TLS 1.3 X25519MLKEM768 — Mitigasi Harvest-Now-Decrypt-Later

**Ringkasan:** Mitigasi HNDL dengan X25519 + ML-KEM-768.

## Penjelasan Teknis

Handshake TLS 1.3 hybrid menggabungkan pertukaran kunci klasik X25519 dengan KEM pasca-kuantum ML-KEM-768. Tujuannya mencegah pihak ketiga menyimpan trafik terenkripsi hari ini untuk didekripsi di masa depan ketika kriptanalisis kuantum matang.

## Diagram Alur

```mermaid
sequenceDiagram
    Client->>Server: ClientHello (X25519MLKEM768)
    Server-->>Client: ServerHello + Hybrid KeyShare
    Client->>Server: Finished (Shared Secret Combined)
```

## Rujukan Repositori & Artefak

- `servers/fixtures/01-hybrid-only.sh`
- `clients/python/client.py`

## Failure Mode & Mitigasi

| Aspek | Detail |
| :--- | :--- |
| **Risiko utama** | Server memilih grup klasik diam-diam karena urutan preferensi tidak dikunci. |
| **Mitigasi praktis** | Sematkan daftar grup yang diizinkan per fixture dan audit group hasil negosiasi. |

## Batas Cakupan

Dokumen ini merujuk pada snapshot laboratorium `v0.1-lab` untuk verifikasi teknis dan bukan klaim sertifikasi produksi.
