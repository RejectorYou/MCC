#!/bin/bash
set -euo pipefail

SESSION="mc_bots"
MC_DIR="$HOME/MCC"
MC_BIN="./MinecraftClient" # Ganti jadi "mono MinecraftClient.exe" jika pakai file .exe
SERVER="kalwi.id:25565"
DELAY_SEC=5

case "${1:-}" in
  1)
    AKUN=("Faradiar2" "Faradiar6" "Faradiar7" "Faradiar8")
    ;;
  2)
    AKUN=("Faradiar3" "Faradiar4" "Faradiar5" "Faradiar9")
    ;;
  3)
    AKUN=("Faradiar10" "Faradiar11" "Faradiar12" "Faradiar13")
    ;;
  4)
    AKUN=("Faradiar14" "Faradiar15" "Snrrriss")
    ;;
  *)
    echo "Gunakan: ./sm.sh [1|2|3|4]"
    echo "  1 = Faradiar2, Faradiar6, Faradiar7, Faradiar8"
    echo "  2 = Faradiar3, Faradiar4, Faradiar5, Faradiar9"
    echo "  3 = Faradiar10, Faradiar11, Faradiar12, Faradiar13"
    echo "  4 = Faradiar14, Faradiar15, Snrrriss"
    exit 1
    ;;
esac

if ! command -v tmux >/dev/null 2>&1; then
  echo "Error: tmux belum terpasang."
  exit 1
fi

if [[ ! -d "$MC_DIR" ]]; then
  echo "Error: folder $MC_DIR tidak ditemukan."
  exit 1
fi

# Jika sesi lama masih ada, hindari tabrakan nama window
if tmux has-session -t "$SESSION" 2>/dev/null; then
  echo "Session '$SESSION' sudah berjalan. Attach dengan: tmux attach -t $SESSION"
  exit 1
fi

# Jika MC_BIN berupa path lokal (mis. ./MinecraftClient), cek izin eksekusi
if [[ "$MC_BIN" == ./* ]] && [[ ! -x "$MC_DIR/${MC_BIN#./}" ]]; then
  echo "Error: $MC_DIR/${MC_BIN#./} tidak bisa dieksekusi (cek chmod +x)."
  exit 1
fi

# Jika butuh invariant globalization di proot-distro Ubuntu, aktifkan baris di bawah:
# export DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1

tmux new-session -d -s "$SESSION" -n "${AKUN[0]}" -c "$MC_DIR" "$MC_BIN ${AKUN[0]} - $SERVER"
sleep "$DELAY_SEC"

for (( i=1; i<${#AKUN[@]}; i++ )); do
  tmux new-window -t "$SESSION" -n "${AKUN[$i]}" -c "$MC_DIR" "$MC_BIN ${AKUN[$i]} - $SERVER"
  sleep "$DELAY_SEC"
done

tmux attach-session -t "$SESSION"
