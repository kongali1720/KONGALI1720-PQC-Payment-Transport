# Kontribusi

## Alur

1. Fork, lalu buat branch dari `main`: `feat/<ringkas>` atau `fix/<ringkas>`.
2. Jalankan `make build && make verify` sebelum commit.
3. Satu PR = satu perubahan. Jangan campur refactor dengan fitur.
4. Isi template PR. Sebutkan fixture mana yang terpengaruh.

## Aturan keras

- Jangan menambah dependensi tanpa alasan yang ditulis di PR.
- Jangan menurunkan `make verify` supaya "lulus". Perbaiki lingkungannya.
- Log di `logs/` tidak di-commit.
- Sertakan output `make matrix` sebelum dan sesudah pada PR yang menyentuh klien.

## Gaya commit

Conventional Commits: `feat:`, `fix:`, `docs:`, `test:`, `chore:`.
Commit berpasangan pakai trailer `Co-authored-by:`.
