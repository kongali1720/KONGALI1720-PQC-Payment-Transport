# Arsitektur Anchoring: Hyperledger Fabric -> Hash ke Ethereum / Bitcoin
- **Peran**: kontrol deteksi & *non-repudiation* pasca-penyelesaian (bukan pengganti TLS hybrid atau HSM).
- **Batching**: agregasi *Merkle root* dari *batch* bukti transaksi terverifikasi di Fabric pada interval tetap.
- **Commit Eksternal**: *anchor* *root* + metadata blok ke jaringan target (mis. EVM/Ethereum atau Bitcoin *OP_RETURN* / *taproot commit* di *testnet* dulu) dan simpan *proof* verifikasi di *audit log*.
