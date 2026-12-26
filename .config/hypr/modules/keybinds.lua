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
hl.bind(mainMod .. "+SHIFT+S", hl.dsp.exec_cmd(apps.screenshot_region))
hl.bind("Print", hl.dsp.exec_cmd(apps.screenshot_output))

-- Workspace management (relative navigation)
local nav_keys = {
	{ next = "Right", prev = "Left" },
	{ next = "L", prev = "H" },
}

for _, k in ipairs(nav_keys) do
	hl.bind(mainMod .. "+CTRL+" .. k.next, hl.dsp.focus({ workspace = "r+1" }))
	hl.bind(mainMod .. "+CTRL+" .. k.prev, hl.dsp.focus({ workspace = "r-1" }))

	hl.bind(mainMod .. "+CTRL+SHIFT+" .. k.next, hl.dsp.window.move({ workspace = "r+1" }))
	hl.bind(mainMod .. "+CTRL+SHIFT+" .. k.prev, hl.dsp.window.move({ workspace = "r-1" }))
end

-- Window focus, swap & resize (Arrows + HJKL)
local dirs = {
	{ key = "Left", vim = "H", dir = "l", resize = { -40, 0 } },
	{ key = "Down", vim = "J", dir = "d", resize = { 0, 40 } },
	{ key = "Up", vim = "K", dir = "u", resize = { 0, -40 } },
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

-- Shortcut bindings: begin (managed by Settings App).
-- Empty shortcuts are disabled and intentionally omitted.
local tideIpc = apps.tide_ipc
hl.bind(mainMod .. "+TAB", hl.dsp.exec_cmd(tideIpc .. " call overview toggle"))
hl.bind(mainMod .. "+bracketright", hl.dsp.exec_cmd(tideIpc .. " call tide swipeRight"))
hl.bind(mainMod .. "+bracketleft", hl.dsp.exec_cmd(tideIpc .. " call tide swipeLeft"))
hl.bind(mainMod .. "+D", hl.dsp.exec_cmd(tideIpc .. " call tide showClock"))
hl.bind(mainMod .. "+T", hl.dsp.exec_cmd(tideIpc .. " call tide showTimer"))
hl.bind(mainMod .. "+SHIFT+M", hl.dsp.exec_cmd(tideIpc .. " call tide togglePlayer"))
hl.bind(mainMod .. "+C", hl.dsp.exec_cmd(tideIpc .. " call tide toggleControlCenter"))
hl.bind(mainMod .. "+P", hl.dsp.exec_cmd(tideIpc .. " call tide togglePowerMenu"))
hl.bind(mainMod .. "+Escape", hl.dsp.exec_cmd(tideIpc .. " call tide lockScreen"))
hl.bind(mainMod .. "+N", hl.dsp.exec_cmd(tideIpc .. " call tide toggleNotificationCenter"))
hl.bind(mainMod .. "+W", hl.dsp.exec_cmd(tideIpc .. " call tide toggleWallpaperPicker"))
hl.bind(mainMod .. "+slash", hl.dsp.exec_cmd(tideIpc .. " call tide toggleApplicationLauncher"))
hl.bind(mainMod .. "+O", hl.dsp.exec_cmd(tideIpc .. " call tide toggleFileShelf"))
hl.bind(mainMod .. "+SHIFT+V", hl.dsp.exec_cmd(tideIpc .. " call tide toggleClipboard"))
hl.bind(mainMod .. "+SHIFT+E", hl.dsp.exec_cmd(tideIpc .. " call tide toggleWeather"))
hl.bind(mainMod .. "+SHIFT+C", hl.dsp.exec_cmd(tideIpc .. " call tide toggleCalendar"))
hl.bind(mainMod .. "+SHIFT+F", hl.dsp.exec_cmd(tideIpc .. " call island toggle"))
-- Shortcut bindings: end.
