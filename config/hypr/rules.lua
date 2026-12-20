hl.window_rule({
  name           = "suppress-maximize-events",
  match          = { class = ".*" },

  suppress_event = "maximize",
})

hl.window_rule({
  name     = "fix-xwayland-drags",
  match    = {
    class      = "^$",
    title      = "^$",
    xwayland   = true,
    float      = true,
    fullscreen = false,
    pin        = false,
  },

  no_focus = true,
})

-- Telegram in workspace 1
hl.window_rule({
  name = "telegram-workspace-1",
  match = { class = "org.telegram.desktop" },
  workspace = 1,
})

-- Zen browser browser in workspace 2
hl.window_rule({
  name = "zen-workspace-2",
  match = { class = "zen" },
  workspace = 2,
})

-- Obsidian in workspace 10
hl.window_rule({
  name = "obsidian-workspace-10",
  match = { class = "md.obsidian.Obsidian" },
  workspace = 10,
})

-- Float wifi impala foot terminal
hl.window_rule({
  name = "wifi-impala-float",
  match = { class = "wifi-impala" },
  float = 1,
  center = 1,
})

-- Float bluetooth bluetui foot terminal
hl.window_rule({
  name = "bluetooth-bluetui-float",
  match = { class = "bluetooth-bluetui" },
  float = 1,
  center = 1,
})

-- Float wallpaper selector foot terminal
hl.window_rule({
  name = "wallpaper-selector-float",
  match = { class = "wallpaper-selector" },
  float = 1,
  center = 1,
})
