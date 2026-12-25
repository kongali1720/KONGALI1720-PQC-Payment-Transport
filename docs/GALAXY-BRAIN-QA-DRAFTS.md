# Draf Q&A GitHub Discussions (Galaxy Brain)

Aktifkan **Discussions** di *Settings* repo `kongali1720/KONGALI1720-PQC-Payment-Transport`, lalu post 2 thread di kategori **Q&A** dan tandai jawaban terverifikasi sebagai **Answer** (oleh akun lain / kolaborator):

1. **Q**: Kenapa `openssl` bawaan WSL Ubuntu 24.04 tidak boleh dipakai langsung untuk uji `X25519MLKEM768`?  
   **A**: Path sistem masih mengarah ke OpenSSL 3.0.x; gunakan prefix terpisah `/opt/ossl35` (`Makefile` target `verify`) agar *handshake* hybrid tervalidasi.
2. **Q**: Kenapa `04-cert-pqc-grup-klasik` wajib gagal pada *test matrix*?  
   **A**: Untuk membuktikan *key exchange* hybrid saja tidak menutupi ketidakselarasan kebijakan otentikasi sertifikat.
