local mainMod = "SUPER"

-- Tiling
hl.bind(mainMod .. " + I", hl.dsp.window.float({ action = "toggle" }), { description = "Toggle float" })
hl.bind(mainMod .. " + U", hl.dsp.layout("togglesplit"), { description = "Toggle split" })
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ "fullscreen", "toggle" }), { description = "Toggle fullscreen" })

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }), { repeating = true, description = "Move focus left" })
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }), { repeating = true, description = "Move focus right" })
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }), { repeating = true, description = "Move focus up" })
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }), { repeating = true, description = "Move focus down" })

-- Swap focus with mainMod + shift + vim keys
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.swap({ direction = "left" }),
  { repeating = true, description = "Swap window left" })
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.swap({ direction = "right" }),
  { repeating = true, description = "Swap window right" })
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.swap({ direction = "up" }),
  { repeating = true, description = "Swap window up" })
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.swap({ direction = "down" }),
  { repeating = true, description = "Swap window down" })

-- Resize windows with mainMod + ctrl + vim keys
hl.bind(mainMod .. " + CTRL + H", hl.dsp.window.resize({ x = -30, y = 0, relative = true }),
  { repeating = true, description = "Resize window left" })
hl.bind(mainMod .. " + CTRL + L", hl.dsp.window.resize({ x = 30, y = 0, relative = true }),
  { repeating = true, description = "Resize window right" })
hl.bind(mainMod .. " + CTRL + K", hl.dsp.window.resize({ x = 0, y = -30, relative = true }),
  { repeating = true, description = "Resize window up" })
hl.bind(mainMod .. " + CTRL + J", hl.dsp.window.resize({ x = 0, y = 30, relative = true }),
  { repeating = true, description = "Resize window down" })

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
-- Move active window to a workspace silently with mainMod + SHIFT + [0-9]
for i = 1, 10 do
  local key = i % 10 -- 10 maps to key 0
  hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }), { description = "Focus workspace i" })
  hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }),
    { description = "Move window to workspace i" })
  hl.bind(mainMod .. " + ALT + " .. key, hl.dsp.window.move({ workspace = i, follow = false }),
    { description = "Move window silently to workspace i" })
end

-- Focus the previous/next workspace
hl.bind(mainMod .. " + ALT + H", hl.dsp.focus({ workspace = "r-1" }), { description = "Focus previous workspace" })
hl.bind(mainMod .. " + ALT + L", hl.dsp.focus({ workspace = "r+1" }), { description = "Focus next workspace" })

-- Move focus between tiled and floating
hl.bind("SUPER + C", function()
  local window = hl.get_active_window()
  if not window then return end

  hl.dispatch(hl.dsp.window.cycle_next({
    floating = not window.floating,
    tiled = window.floating,
  }), { description = "Move focus between tiled and floating windows" })
end, { description = "Switch focus between tiled and floating windows" })

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"), { description = "Focus special workspace" })
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }),
  { description = "Move window to special workspace" })

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true, description = "Move window" })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true, description = "Resize window" })

-- Picture in picture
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
end, { description = "Toggle picture in picture" })
