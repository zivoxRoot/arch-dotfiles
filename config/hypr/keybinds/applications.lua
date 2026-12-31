local mainMod     = "SUPER"

local terminal    = "footclient"
local fileManager = "nautilus"
local appMenu     = "pkill rofi || rofi -show drun -theme $HOME/.config/rofi/theme.rasi -i -matching fuzzy"
local mainMenu    = "dot-main-menu"

-- Apps
hl.bind(mainMod .. " + Q", hl.dsp.window.close(), { description = "Close focused window" })
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd(appMenu), { description = "Open app launcher" })
hl.bind("ALT + Space", hl.dsp.exec_cmd(mainMenu), { description = "Open main menu" })
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal), { description = "Open terminal" })
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("footclient --class=popup dot-foot-reload-theme --exec impala"),
  { description = "Open wifi manager" })
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("footclient --class=popup dot-foot-reload-theme --exec bluetui"),
  { description = "Open bluetooth manager" })
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager), { description = "Open file manager" })
