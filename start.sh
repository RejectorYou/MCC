#!/bin/bash
set -euo pipefail

SESSION="mc_bots"
MC_DIR="$HOME/MCC"
MC_BIN="./MinecraftClient" # Ganti jadi "mono MinecraftClient.exe" jika pakai file .exe
SERVER="kalwi.id:25565"
DELAY_SEC=10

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

tmux new-session -d -s "$SESSION" -n "${AKUN[0]}" -c "$MC_DIR" "$MC_BIN ${AKUN[0]} - $SERVER"
sleep "$DELAY_SEC"

for (( i=1; i<=${#AKUN[@]}; i++ )); do
  tmux new-window -t "$SESSION" -n "${AKUN[$i]}" -c "$MC_DIR" "$MC_BIN ${AKUN[$i]} - $SERVER"
  sleep "$DELAY_SEC"
done

tmux attach-session -t "$SESSION"
