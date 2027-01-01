-- Core Hyprland shortcuts (conflict-free with Tide Island managed binds).
local apps = require("modules.programs")
local customProgramsPath = package.searchpath("custom.programs", package.path)
if customProgramsPath then
  local ok, overrides = pcall(require, "custom.programs")
  if ok and type(overrides) == "table" then
    for name, command in pairs(overrides) do
      apps[name] = command
    end
  elseif not ok and print then
    print("[hyprland.lua] Failed to load custom.programs: " .. tostring(overrides))
  end
end
local mainMod = "SUPER"

-- Applications & window actions
hl.bind(mainMod .. "+Return", hl.dsp.exec_cmd(apps.terminal))
hl.bind(mainMod .. "+E", hl.dsp.exec_cmd(apps.file_manager))
hl.bind(mainMod .. "+B", hl.dsp.exec_cmd(apps.browser))
hl.bind(mainMod .. "+Q", hl.dsp.window.close())
hl.bind(mainMod .. "+F", hl.dsp.window.fullscreen({ action = "toggle" }))
hl.bind(mainMod .. "+V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. "+M", hl.dsp.exit())

-- Screenshots
-- hl.bind(mainMod .. "+SHIFT+S", hl.dsp.exec_cmd("hyprshot -m region"))
hl.bind(mainMod .. "+SHIFT+S", hl.dsp.exec_cmd(apps.screenshot_region))
hl.bind("Print", hl.dsp.exec_cmd(apps.screenshot_output))

-- Workspace management (relative navigation)
local nav_keys = {
  { next = "Right", prev = "Left" },
  { next = "L",     prev = "H" },
}

for _, k in ipairs(nav_keys) do
  hl.bind(mainMod .. "+CTRL+" .. k.next, hl.dsp.focus({ workspace = "r+1" }))
  hl.bind(mainMod .. "+CTRL+" .. k.prev, hl.dsp.focus({ workspace = "r-1" }))

  hl.bind(mainMod .. "+CTRL+SHIFT+" .. k.next, hl.dsp.window.move({ workspace = "r+1" }))
  hl.bind(mainMod .. "+CTRL+SHIFT+" .. k.prev, hl.dsp.window.move({ workspace = "r-1" }))
end

-- Window focus, swap & resize (Arrows + HJKL)
local dirs = {
  { key = "Left",  vim = "H", dir = "l", resize = { -40, 0 } },
  { key = "Down",  vim = "J", dir = "d", resize = { 0, 40 } },
  { key = "Up",    vim = "K", dir = "u", resize = { 0, -40 } },
  { key = "Right", vim = "L", dir = "r", resize = { 40, 0 } },
}

for _, d in ipairs(dirs) do
  for _, k in ipairs({ d.key, d.vim }) do
    hl.bind(mainMod .. "+" .. k, hl.dsp.focus({ direction = d.dir }))
    hl.bind(mainMod .. "+SHIFT+" .. k, hl.dsp.window.swap({ direction = d.dir }))
    hl.bind(
      mainMod .. "+ALT+" .. k,
      hl.dsp.window.resize({ x = d.resize[1], y = d.resize[2], relative = true }),
      { repeating = true }
    )
  end
end

-- Scroll workspaces & move/resize windows with mouse
hl.bind(mainMod .. "+mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. "+mouse_up", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. "+mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. "+mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Numbered workspaces 1-10
for workspace = 1, 10 do
  local key = tostring(workspace % 10)
  hl.bind(mainMod .. "+" .. key, hl.dsp.focus({ workspace = workspace }))
  hl.bind(mainMod .. "+SHIFT+" .. key, hl.dsp.window.move({ workspace = workspace }))
end

hl.bind("SUPER + L",
  hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call tide lockScreen"))
hl.bind("SUPER + Tab",
  hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call overview toggle"))
hl.bind("SUPER + Right",
  hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call tide swipeRight"))
hl.bind("SUPER + Left",
  hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call tide swipeLeft"))
hl.bind("SUPER + Down",
  hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call tide showClock"))
hl.bind("SUPER + T",
  hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call tide showTimer"))
hl.bind("SUPER + M",
  hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call tide togglePlayer"))
hl.bind("SUPER + C",
  hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call tide toggleControlCenter"))
hl.bind("SUPER + P",
  hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call tide togglePowerMenu"))
hl.bind("SUPER + N",
  hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call tide toggleNotificationCenter"))
hl.bind("SUPER + W",
  hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call tide toggleWallpaperPicker"))
hl.bind("SUPER + slash",
  hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call tide toggleApplicationLauncher"))
hl.bind("SUPER + O",
  hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call tide toggleFileShelf"))
hl.bind("SUPER + V",
  hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call tide toggleClipboard"))
hl.bind("SUPER + E",
  hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call tide toggleWeather"))
hl.bind("SUPER + K",
  hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call tide toggleCalendar"))
hl.bind("SUPER + F",
  hl.dsp.exec_cmd("/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call island toggle"))
