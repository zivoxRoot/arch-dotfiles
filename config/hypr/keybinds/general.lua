local mainMod = "SUPER"

-- Notifications
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("dunstctl history-pop"))
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("dunstctl history-pop"))
hl.bind(mainMod .. " + CTRL + N", hl.dsp.exec_cmd("dunstctl set-paused toggle"))
hl.bind(mainMod .. " + SHIFT + N", hl.dsp.exec_cmd("dunstctl close-all"))
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd("dunstctl context"))

-- STT
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd("dot-stt-toggle fr"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("dot-stt-toggle en"))

-- Screen lock
hl.bind(mainMod .. " + Delete", hl.dsp.exec_cmd("hyprctl switchxkblayout all 0 && hyprlock"))

-- Switch keyboard layout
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
