-- Load ~/.local/bin in PATH for hyprland
hl.env("PATH", os.getenv("HOME") .. "/.local/bin:" .. os.getenv("PATH"))

hl.env("HYPRCURSOR_THEME", "Bibata-Modern-Ice")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "Bibata-Modern-Ice")
hl.env("XCURSOR_SIZE", "24")

hl.env("GTK_THEME", "Adwaita:dark")
hl.env("QT_STYLE_OVERRIDE", "Adwaita:dark")
hl.env("COLOR_SCHEME", "prefer-dark")
hl.env("GTK_APPLICATION_PREFER_DARK_THEME", "1")
