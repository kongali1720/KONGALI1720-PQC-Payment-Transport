#!/usr/bin/env bash
set -euo pipefail

MODE="${1:-}"

case "$MODE" in
  quickdraw)
    n=$(( RANDOM % 900 + 100 ))
    url="$(gh issue create --title "chore: catatan uji $n" --body "Membuka lalu menutup segera untuk validasi alur issue.")"
    echo "issue: $url"
    gh issue close "${url##*/}" --comment "Selesai, tidak ada tindak lanjut."
    echo "tertutup dalam < 5 menit"
    ;;
  pull-shark)
    b="chore/log-$(date +%s)"
    git checkout -b "$b"
    printf '\n<!-- %s -->\n' "$(date -Is)" >> logs/.gitkeep
    git add logs/.gitkeep
    git commit -q -m "chore: catatan log $(date +%F)"
    git push -q -u origin "$b"
    gh pr create --title "chore: catatan log $(date +%F)" --body "Perubahan kecil pada penanda log." --fill
    echo "PR dibuat. Merge dengan: gh pr merge --merge"
    ;;
  yolo)
    b="chore/yolo-$(date +%s)"
    git checkout -b "$b"
    printf '\n<!-- yolo %s -->\n' "$(date -Is)" >> logs/.gitkeep
    git add logs/.gitkeep
    git commit -q -m "chore: penanda yolo $(date +%F)"
    git push -q -u origin "$b"
    gh pr create --title "chore: penanda yolo" --body "Merge tanpa review." --fill
    gh pr merge --merge --delete-branch
    echo "ter-merge tanpa review"
    ;;
  pair)
    who="${2:-}"
    [ -n "$who" ] || { echo "pakai: $0 pair <user> <email>"; exit 1; }
    git commit -q --allow-empty -m "chore: pair $(date +%F)" -m "Co-authored-by: $who <$who@users.noreply.github.com>"
    git push -q
    echo "commit ber-trailer dibuat, push ke branch aktif"
    ;;
  *)
    echo "pakai: $0 {quickdraw|pull-shark|yolo|pair <user>}"
    exit 1
    ;;
esac
