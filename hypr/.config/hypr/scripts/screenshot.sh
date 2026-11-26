#!/usr/bin/env bash
set -euo pipefail

DIR="${XDG_PICTURES_DIR:-$HOME/Pictures}/Screenshots"
mkdir -p "$DIR"
FILE="$DIR/screenshot_$(date +%Y-%m-%d_%H-%M-%S).png"

case "${1:-full}" in
    full)
        grim "$FILE"
        ;;
    window)
        GEOM="$(hyprctl activewindow -j | jq -r '"\(.at[0]),\(.at[1]) \(.size[0])x\(.size[1])"')"
        [[ -n "$GEOM" && "$GEOM" != "null,null nullxnull" ]] || exit 1
        grim -g "$GEOM" "$FILE"
        ;;
    edit)
        GEOM="$(slurp)" || exit 0
        grim -g "$GEOM" - | satty --filename - --output-filename "$FILE" --copy-command wl-copy --save-after-copy
        exit 0
        ;;
    *)
        echo "Usage: $0 {full|window|edit}" >&2
        exit 1
        ;;
esac

wl-copy < "$FILE"
notify-send "Screenshot saved" "$(basename "$FILE") copied to clipboard" -i "$FILE" -t 2500
