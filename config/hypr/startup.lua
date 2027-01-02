hl.on("hyprland.start", function()
  -- Desktop components
  hl.exec_cmd("foot --server")
  hl.exec_cmd("awww-daemon")
  hl.exec_cmd("dunst")
  hl.exec_cmd("waybar")
  hl.exec_cmd("udiskie")
  hl.exec_cmd("hyprsunset")
  hl.exec_cmd("hypridle")
  hl.exec_cmd("dot-watch-bluetooth")
  hl.exec_cmd("dot-watch-battery")
  hl.exec_cmd("wl-paste --watch cliphist store")
  -- hl.exec_cmd("hyprctl setcursor Bibata-Modern-Ice 24")

  -- Startup apps
  hl.exec_cmd("Telegram")
  hl.exec_cmd("obsidian")
  hl.exec_cmd("zen")
  hl.exec_cmd("footclient", { workspace = 3 })
  hl.exec_cmd("claude-desktop", { workspace = 4 })
  hl.exec_cmd("footclient rmpc", { workspace = 9 })

  hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
end)
