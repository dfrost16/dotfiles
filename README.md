# Hyprland + Noctalia Dotfiles

Modular Hyprland (Lua) configuration paired with [Noctalia Shell](https://github.com/noctalia-dev/noctalia), Ghostty, Vicinae, Starship, Fastfetch, Zathura, and KWallet secret portal integration for Arch / CachyOS.

## Showcase

| Desktop & Noctalia Bar | Ghostty, Fastfetch & Starship |
| :---: | :---: |
| ![Desktop](assets/desktop.png) | ![Terminal](assets/terminal.png) |

| Vicinae Launcher | Tiled Workflow (Helium + Cava + Kopuz) |
| :---: | :---: |
| ![Launcher](assets/launcher.png) | ![Tiling](assets/tiling.png) |

## Structure

- `hypr/.config/hypr/hyprland.lua` — Autostart (`hl.on("hyprland.start", ...)`) and modular `require(...)` includes
- `hypr/.config/hypr/modules/`
  - `monitor.lua` — Display resolution, refresh rate, and HiDPI scaling
  - `env.lua` — Wayland, Qt, Electron, and cursor environment variables
  - `windows.lua` — Gaps, borders, blur, shadows, and window rules
  - `animations.lua` — Bezier curves and animations
  - `keybindings.lua` — Apps, Noctalia IPC, screenshots, workspaces, hardware keys
  - `misc.lua` — Input/touchpad, gestures, dwindle/master layout, misc behavior
- `portal/.config/xdg-desktop-portal/hyprland-portals.conf` — Routes `Secret` portal requests to KWallet so browsers and Electron apps stay logged in across KDE and Hyprland

## Install

```bash
git clone <your-repo-url> ~/dotfiles
cd ~/dotfiles
./install.sh --packages   # installs packages + symlinks configs
# or ./install.sh         # symlinks configs only
```

## Keybindings

| Shortcut | Action |
| :--- | :--- |
| `SUPER + Return` | Ghostty terminal |
| `SUPER + B` | Helium browser |
| `SUPER + E` | Dolphin file manager |
| `SUPER + Space` | Vicinae Launcher |
| `SUPER + D` | Noctalia Launcher |
| `SUPER + S` | Noctalia Control Center |
| `SUPER + W` | Noctalia Wallpaper Picker |
| `SUPER + V` | Clipboard history (`cliphist`) |
| `SUPER + L` | Lock screen |
| `SUPER + Esc` | Session / Power menu |
| `Print` | Fullscreen screenshot (save + clipboard) |
| `SUPER + Print` | Region screenshot + annotate in Satty |
| `ALT + S` | Active window screenshot (save + clipboard) |
| `SUPER + Q` | Close window |
| `SUPER + Ctrl + Q` | Exit Hyprland |
