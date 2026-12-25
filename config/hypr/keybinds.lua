local mainMod     = "SUPER"

local terminal    = "footclient"
local fileManager = "dolphin"
local appMenu     = "pkill rofi || rofi -show drun -theme $HOME/.config/rofi/theme.rasi -i -matching fuzzy"
local mainMenu    = "dot-main-menu"

-- Apps
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd(appMenu))
hl.bind("ALT + Space", hl.dsp.exec_cmd(mainMenu))
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("dot-wifi-manage"))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("dot-bluetooth-manage"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))

hl.bind(mainMod .. " + Delete", hl.dsp.exec_cmd("hyprctl switchxkblayout all 0 && hyprlock"))

-- Notifications
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("dunstctl history-pop"))
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("dunstctl history-pop"))
hl.bind(mainMod .. " + CTRL + N", hl.dsp.exec_cmd("dunstctl set-paused toggle"))
hl.bind(mainMod .. " + SHIFT + N", hl.dsp.exec_cmd("dunstctl close-all"))
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd("dunstctl context"))

-- Tiling
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + U", hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ "fullscreen", "toggle" }))

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))

-- Swap focus with mainMod + shift + vim keys
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.swap({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.swap({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.swap({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.swap({ direction = "down" }))

-- Resize windows with mainMod + ctrl + vim keys
hl.bind(mainMod .. " + CTRL + H", hl.dsp.window.resize({ x = -30, y = 0, relative = true }))
hl.bind(mainMod .. " + CTRL + L", hl.dsp.window.resize({ x = 30, y = 0, relative = true }))
hl.bind(mainMod .. " + CTRL + K", hl.dsp.window.resize({ x = 0, y = -30, relative = true }))
hl.bind(mainMod .. " + CTRL + J", hl.dsp.window.resize({ x = 0, y = 30, relative = true }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
-- Move active window to a workspace silently with mainMod + SHIFT + [0-9]
for i = 1, 10 do
  local key = i % 10 -- 10 maps to key 0
  hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
  hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
  hl.bind(mainMod .. " + ALT + " .. key, hl.dsp.window.move({ workspace = i, follow = false }))
end

-- Focus the previous/next workspace
hl.bind(mainMod .. " + ALT + H", hl.dsp.focus({ workspace = "r-1" }))
hl.bind(mainMod .. " + ALT + L", hl.dsp.focus({ workspace = "r+1" }))

-- Move focus between tiled and floating
hl.bind("SUPER + C", function()
  local window = hl.get_active_window()
  if not window then return end

  hl.dispatch(hl.dsp.window.cycle_next({
    floating = not window.floating,
    tiled = window.floating,
  }))
end, { description = "Switch focus between tiled and floating windows" })

---------------------------------------------------
-- Automatic rule for browser PiP
hl.window_rule({
  name = "browser-pip",
  match = { title = "^[Pp]icture[- ]in[- ][Pp]icture$" },
  float = true,
  pin = true,
  keep_aspect_ratio = true,
  size = { "monitor_w*0.25", "monitor_h*0.25" },
  move = { "monitor_w*0.75-20", "monitor_h*0.75-20" },
})

-- Toggle the same thing on any focused window (mpv, etc.)
hl.bind("SUPER + P", function()
  local w = hl.get_active_window()
  if not w then return end

  if w.pinned then
    hl.dispatch(hl.dsp.window.pin({ action = "off" }))
    hl.dispatch(hl.dsp.window.float({ action = "off" }))
    return
  end

  local m = w.monitor
  local mw, mh = m.width / m.scale, m.height / m.scale
  local width, height = math.floor(mw * 0.25), math.floor(mh * 0.25)

  hl.dispatch(hl.dsp.window.float({ action = "on" }))
  hl.dispatch(hl.dsp.window.resize({ x = width, y = height }))
  hl.dispatch(hl.dsp.window.move({
    x = math.floor(m.x + mw - width - 20),
    y = math.floor(m.y + mh - height - 20),
  }))
  hl.dispatch(hl.dsp.window.pin({ action = "on" }))
end)
---------------------------------------------------

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- switch keyboard layout
hl.bind("CTRL + SPACE", hl.dsp.exec_cmd("hyprctl switchxkblayout all next && dot-current-language --notify"))

-- Brightness PC
hl.bind(mainMod .. " + SHIFT + Prior", hl.dsp.exec_cmd("brightnessctl -n2 set 5%+ && dot-notify-brightness"),
  { locked = true, repeating = true })
hl.bind(mainMod .. " + SHIFT + Next", hl.dsp.exec_cmd("brightnessctl -n2 set 5%- && dot-notify-brightness"),
  { locked = true, repeating = true })

-- Brightness laptop
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -n2 set 5%+ && dot-notify-brightness"),
  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -n2 set 5%- && dot-notify-brightness"),
  { locked = true, repeating = true })
hl.bind(mainMod .. " + XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -n2 set 1%+ && dot-notify-brightness"),
  { locked = true, repeating = true })
hl.bind(mainMod .. " + XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -n2 set 1%- && dot-notify-brightness"),
  { locked = true, repeating = true })

-- Volume PC
hl.bind(mainMod .. " + Prior", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+ && dot-notify-volume"),
  { locked = true, repeating = true })
hl.bind(mainMod .. " + Next", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%- && dot-notify-volume"),
  { locked = true, repeating = true })
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle && dot-notify-volume"),
  { locked = true, repeating = true })
-- Volume laptop
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+ && dot-notify-volume"),
  { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%- && dot-notify-volume"),
  { locked = true, repeating = true })
hl.bind(mainMod .. " + XF86AudioRaiseVolume",
  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 1%+ && dot-notify-volume"),
  { locked = true, repeating = true })
hl.bind(mainMod .. " + XF86AudioLowerVolume",
  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 1%- && dot-notify-volume"),
  { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle && dot-notify-volume"),
  { locked = true, repeating = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
  { locked = true, repeating = true })
