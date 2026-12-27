local mainMod     = "SUPER"

local terminal    = "footclient"
local fileManager = "nautilus"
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
