-- Window Appearance, Decoration & Rules

hl.config({
    general = {
        gaps_in = 2,
        gaps_out = 5,
        border_size = 2,
        col = {
            active_border = 0xff89b4fa,
            inactive_border = 0xaa45475a,
        },
        layout = "dwindle",
        resize_on_border = true,
        allow_tearing = false,
    },
    decoration = {
        rounding = 12,
        active_opacity = 1.0,
        inactive_opacity = 0.95,
        blur = {
            enabled = true,
            size = 6,
            passes = 3,
            new_optimizations = true,
            ignore_opacity = true,
        },
        shadow = {
            enabled = true,
            range = 16,
            render_power = 3,
            color = "rgba(00000066)",
        },
    },
})

-- ── App & Terminal Rules ───────────────────────────────────────
hl.window_rule({
    name    = "ghostty-opacity",
    match   = { class = "^(com\\.mitchellh\\.ghostty)$" },
    opacity = "0.92 0.85",
})

-- ── Picture-in-Picture ─────────────────────────────────────────
hl.window_rule({
    name              = "pip-float-pin",
    match             = { title = "^(Picture-in-Picture|Picture in picture)$" },
    float             = true,
    pin               = true,
    keep_aspect_ratio = true,
    size              = "25% 25%",
    move              = "73% 72%",
})

-- ── Floating Dialogs & Utilities ───────────────────────────────
hl.window_rule({
    name  = "float-system-utilities",
    match = { class = "^(org\\.kde\\.polkit-kde-authentication-agent-1|org\\.pulseaudio\\.pavucontrol|pavucontrol|blueman-manager|nm-connection-editor|xdg-desktop-portal-gtk|qt6ct|nwg-look)$" },
    float = true,
})

hl.window_rule({
    name   = "float-satty",
    match  = { class = "^(com\\.gabm\\.satty|satty)$" },
    float  = true,
    center = true,
})

hl.window_rule({
    name  = "float-file-dialogs",
    match = { title = "^(Open File|Save File|Select a File|Confirm to replace files|File Operation Progress)$" },
    float = true,
})

hl.window_rule({
    name  = "float-dolphin-progress",
    match = { class = "^(org\\.kde\\.dolphin)$", title = "^(Progress Dialog|Copying|Moving|Deleting).*$" },
    float = true,
})

-- ── Fullscreen & Media Ergonomics ──────────────────────────────
hl.window_rule({
    name         = "fullscreen-idle-inhibit",
    match        = { fullscreen = true },
    idle_inhibit = "fullscreen",
    no_blur      = true,
    opaque       = true,
})

hl.window_rule({
    name    = "media-opaque-noblur",
    match   = { class = "^(mpv|vlc)$" },
    no_blur = true,
    opaque  = true,
})

hl.window_rule({
    name           = "suppress-maximize-events",
    match          = { class = ".*" },
    suppress_event = "maximize",
})

-- ── Layer Rules ────────────────────────────────────────────────
hl.layer_rule({
    name         = "vicinae-blur",
    match        = { namespace = "^vicinae$" },
    blur         = true,
    ignore_alpha = 0.5,
})
