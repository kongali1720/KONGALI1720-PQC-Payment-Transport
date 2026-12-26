# 5. TLS 1.3 X25519MLKEM768

Menggabungkan pertukaran kunci klasik (`X25519`) dengan KEM pasca-kuantum (`ML-KEM-768`) untuk mitigasi HNDL.

## Alur Ringkas

```mermaid
flowchart LR
    A["Input Lab (WSL2)"] --> B["Validasi & Guard"]
    B --> C["Artefak / Bukti v0.1-lab"]
```

## Rujukan Repositori
- Berkas terkait: `servers/fixtures/01-hybrid-only.sh, clients/python/client.py`

## Failure Mode Umum & Mitigasi
- **Risiko:** Negosiasi jatuh ke grup klasik tanpa tercatat di telemetri.
- **Mitigasi:** Kunci grup yang diizinkan per profil dan verifikasi cipher/group hasil *handshake*.

## Batas Cakupan
Dokumentasi ini merujuk pada snapshot `v0.1-lab` untuk keperluan verifikasi teknis dan bukan klaim sertifikasi produksi.
