local mainMod = "SUPER"

-- Notifications
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("dunstctl history-pop"),
  { repeating = true, description = "Pop notification from history" })
hl.bind(mainMod .. " + CTRL + N", hl.dsp.exec_cmd("dunstctl set-paused toggle"),
  { description = "Toggle do not disturb" })
hl.bind(mainMod .. " + SHIFT + N", hl.dsp.exec_cmd("dunstctl close-all"), { description = "Close all notifications" })
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd("dunstctl context"),
  { description = "Show list of action of current notifications" })

-- Clipboard
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("footclient --class=popup dot-foot-reload-theme --exec dot-clipboard-manager"),
  { description = "Opens the clipboard manager" })

-- STT
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd("dot-stt-toggle fr"), { description = "Toggle speech to text in french" })
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("dot-stt-toggle en"),
  { description = "Toggle speech to text in english" })

-- Screen lock
hl.bind(mainMod .. " + Delete", hl.dsp.exec_cmd("hyprctl switchxkblayout all 0 && hyprlock"),
  { description = "Lock screen" })

-- Switch keyboard layout
hl.bind("CTRL + SPACE", hl.dsp.exec_cmd("hyprctl switchxkblayout all next && dot-current-language --notify"),
  { locked = true, description = "Switch keyboard layout" })

-- Keybinds cheat sheet
hl.bind(mainMod .. " + ALT + K", hl.dsp.exec_cmd("dot-keybinds-cheat-sheet"),
  { description = "Open keybinds cheat sheet" })

-- Brightness PC
hl.bind(mainMod .. " + SHIFT + Prior", hl.dsp.exec_cmd("brightnessctl -n2 set 5%+ && dot-notify-brightness"),
  { locked = true, repeating = true, description = "Brightness up" })
hl.bind(mainMod .. " + SHIFT + Next", hl.dsp.exec_cmd("brightnessctl -n2 set 5%- && dot-notify-brightness"),
  { locked = true, repeating = true, description = "Brightness down" })

-- Brightness laptop
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -n2 set 5%+ && dot-notify-brightness"),
  { locked = true, repeating = true, description = "Brightness up" })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -n2 set 5%- && dot-notify-brightness"),
  { locked = true, repeating = true, description = "Brightness down" })
hl.bind(mainMod .. " + XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -n2 set 1%+ && dot-notify-brightness"),
  { locked = true, repeating = true, description = "Brightness up a little" })
hl.bind(mainMod .. " + XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -n2 set 1%- && dot-notify-brightness"),
  { locked = true, repeating = true, description = "Brightness down a little" })

-- Volume PC
hl.bind(mainMod .. " + Prior", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+ && dot-notify-volume"),
  { locked = true, repeating = true, description = "Volume up" })
hl.bind(mainMod .. " + Next", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%- && dot-notify-volume"),
  { locked = true, repeating = true, description = "Volume down" })
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle && dot-notify-volume"),
  { locked = true, repeating = true, description = "Toggle volume mute" })
-- Volume laptop
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+ && dot-notify-volume"),
  { locked = true, repeating = true, description = "Volume up" })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%- && dot-notify-volume"),
  { locked = true, repeating = true, description = "Volume down" })
hl.bind(mainMod .. " + XF86AudioRaiseVolume",
  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 1%+ && dot-notify-volume"),
  { locked = true, repeating = true, description = "Volume up a little" })
hl.bind(mainMod .. " + XF86AudioLowerVolume",
  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 1%- && dot-notify-volume"),
  { locked = true, repeating = true, description = "Volume down a little" })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle && dot-notify-volume"),
  { locked = true, repeating = true, description = "Toggle volume mute" })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
  { locked = true, repeating = true, description = "Toggle mic mute" })
