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

-- Telegram in workspace 1 & hide from screen share
hl.window_rule({
  name = "telegram-workspace-1",
  match = { class = "org.telegram.desktop" },
  workspace = 1,
  no_screen_share = 1,
})

-- Zen browser browser in workspace 2
hl.window_rule({
  name = "zen-workspace-2",
  match = { class = "zen" },
  workspace = 2,
  float = 0,
})

-- Obsidian in workspace 10 & hide from screen share
hl.window_rule({
  name = "obsidian-workspace-10",
  match = { class = "md.obsidian.Obsidian" },
  workspace = 10,
  no_screen_share = 1,
})

-- Float terminal apps in popup foot window
-- Small
hl.window_rule({
  name = "float-apps",
  match = { class = "popup" },
  float = 1,
  center = 1,
})
-- Big
hl.window_rule({
  name = "float-apps-big",
  match = { class = "popup-big" },
  float = 1,
  center = 1,
  size = { "monitor_w * 0.7", "monitor_h * 0.7" },
})

-- Float satty
hl.window_rule({
  name = "float-satty",
  match = { class = "com.gabm.satty" },
  float = 1,
  center = 1,
  size = { "monitor_w * 0.7", "monitor_h * 0.7" },
})

-- Float imv
hl.window_rule({
  name = "float-imv",
  match = { class = "imv" },
  float = 1,
  center = 1,
})

-- Float mpv
hl.window_rule({
  name = "float-mpv",
  match = { class = "mpv" },
  float = 1,
  center = 1,
  size = { "monitor_w * 0.7", "monitor_h * 0.7" },
})

-- Picture in picture mode
hl.window_rule({
  name = "browser-pip",
  match = { title = "^[Pp]icture[- ]in[- ][Pp]icture$" },
  float = true,
  pin = true,
  keep_aspect_ratio = true,
  size = { "monitor_w*0.25", "monitor_h*0.25" },
  move = { "monitor_w*0.75-20", "monitor_h*0.75-20" },
})

-- Float obsidian settings
hl.window_rule({
  name = "float-obsidian-settings",
  match = { class = "md.obsidian.Obsidian", title = "^Settings.*" },
  float = 1,
  center = 1,
  size = { "monitor_w * 0.7", "monitor_h * 0.7" },
})

-- Float nautilus upload/download
hl.window_rule({
  name = "float-nautilus-upload-download",
  match = { class = "xdg-desktop-portal-gtk" },
  float = 1,
  center = 1,
  size = { "monitor_w * 0.5", "monitor_h * 0.7" },
})
