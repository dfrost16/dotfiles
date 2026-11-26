-- Hyprland Entry Point — Autostart & Modular Includes

-- ── Autostart ──────────────────────────────────────────────────
hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("/usr/lib/polkit-kde-authentication-agent-1")
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
    hl.exec_cmd("noctalia")
    hl.exec_cmd("vicinae server")
end)

-- ── Modular Configs ────────────────────────────────────────────
require("modules.monitor")
require("modules.env")
require("modules.windows")
require("modules.animations")
require("modules.keybindings")
require("modules.misc")

-- For Noctalia Color templates
require("noctalia").apply_theme()
