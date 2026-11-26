#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WITH_PACKAGES=false

if [[ "${1:-}" == "--packages" ]]; then
    WITH_PACKAGES=true
fi

if $WITH_PACKAGES; then
    echo "Installing required packages..."
    sudo pacman -S --needed - < "$REPO_DIR/packages.txt"
fi

link_config() {
    local src="$1"
    local dst="$2"

    mkdir -p "$(dirname "$dst")"
    if [[ -e "$dst" && ! -L "$dst" ]]; then
        local bak="${dst}.bak.$(date +%Y%m%d_%H%M%S)"
        echo "Backing up existing $dst -> $bak"
        mv "$dst" "$bak"
    elif [[ -L "$dst" ]]; then
        rm "$dst"
    fi

    ln -s "$src" "$dst"
    echo "Linked $dst -> $src"
}

link_config "$REPO_DIR/hypr/.config/hypr" "$HOME/.config/hypr"
link_config "$REPO_DIR/noctalia/.config/noctalia/bar.toml" "$HOME/.config/noctalia/bar.toml"
link_config "$REPO_DIR/starship/.config/starship.toml" "$HOME/.config/starship.toml"
link_config "$REPO_DIR/fastfetch/.config/fastfetch" "$HOME/.config/fastfetch"
link_config "$REPO_DIR/zathura/.config/zathura" "$HOME/.config/zathura"
link_config "$REPO_DIR/scripts/.local/bin/zathura-tui" "$HOME/.local/bin/zathura-tui"
link_config "$REPO_DIR/portal/.config/xdg-desktop-portal/hyprland-portals.conf" "$HOME/.config/xdg-desktop-portal/hyprland-portals.conf"

echo "Done! Log into Hyprland from your display manager (SDDM)."
