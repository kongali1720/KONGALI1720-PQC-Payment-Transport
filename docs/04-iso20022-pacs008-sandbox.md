# Profil Skema ISO 20022 `pacs.008` & Integrasi Sandbox
- **Tujuan**: memetakan *field* kritis (`MsgId`, `CreDtTm`, `IntrBkSttlmAmt`, `DbtrAcct`, `CdtrAcct`, `UETR`) ke *canonical digest* sebelum *signing* HSM.
- **Transport**: jalankan di atas kanal TLS 1.3 yang lolos `M-01`/`M-02`; tandai *header* telemetri bila *adapter* sandbox hanya mendukung `M-03`.
- **Idempotency & Audit**: simpan `SHA-256(canonical_xml)` + `UETR` + status verifikasi tanda tangan sebelum *dispatch* ke *adapter* SWIFT/Visa/UnionPay *sandbox*.
