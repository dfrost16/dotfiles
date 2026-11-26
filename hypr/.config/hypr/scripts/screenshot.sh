#!/usr/bin/env bash
set -euo pipefail

DIR="${XDG_PICTURES_DIR:-$HOME/Pictures}/Screenshots"
mkdir -p "$DIR"
FILE="$DIR/screenshot_$(date +%Y-%m-%d_%H-%M-%S).png"

case "${1:-region}" in
    region)
        GEOM="$(slurp)" || exit 0
        grim -g "$GEOM" "$FILE"
        ;;
    full)
        grim "$FILE"
        ;;
    edit)
        GEOM="$(slurp)" || exit 0
        grim -g "$GEOM" - | satty --filename - --output-filename "$FILE" --copy-command wl-copy
        exit 0
        ;;
    *)
        echo "Usage: $0 {region|full|edit}" >&2
        exit 1
        ;;
esac

wl-copy < "$FILE"
notify-send "Screenshot saved" "$(basename "$FILE") copied to clipboard" -i "$FILE" -t 2500
