-- Load ~/.local/bin in PATH for hyprland
hl.env("PATH", os.getenv("HOME") .. "/.local/bin:" .. os.getenv("PATH"))

hl.env("HYPRCURSOR_THEME", "Bibata-Material-Apricot")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "Bibata-Material-Apricot")
hl.env("XCURSOR_SIZE", "24")

hl.env("COLOR_SCHEME", "prefer-dark")
hl.env("GTK_APPLICATION_PREFER_DARK_THEME", "1")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
