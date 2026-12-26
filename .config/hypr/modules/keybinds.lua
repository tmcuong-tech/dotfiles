-- Core Hyprland shortcuts (conflict-free with Tide Island managed binds).
local apps = require("modules.programs")
local utils = require("modules.utils")
local mainMod = "SUPER"

-- Applications & window actions
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(apps.terminal))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(apps.file_manager))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(apps.browser))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ action = "toggle" }))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(
	mainMod .. " + M",
	utils.has_cmd("hyprshutdown") and hl.dsp.exec_cmd("hyprshutdown") or hl.dsp.exit()
)

-- Screenshots
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd(apps.screenshot_region))
hl.bind("Print", hl.dsp.exec_cmd(apps.screenshot_output))

-- Workspace management (relative navigation)
local nav_keys = {
	{ next = "Right", prev = "Left" },
	{ next = "L", prev = "H" },
}

for _, k in ipairs(nav_keys) do
	hl.bind(mainMod .. " + CTRL + " .. k.next, hl.dsp.focus({ workspace = "r+1" }))
	hl.bind(mainMod .. " + CTRL + " .. k.prev, hl.dsp.focus({ workspace = "r-1" }))

	hl.bind(mainMod .. " + CTRL + SHIFT + " .. k.next, hl.dsp.window.move({ workspace = "r+1" }))
	hl.bind(mainMod .. " + CTRL + SHIFT + " .. k.prev, hl.dsp.window.move({ workspace = "r-1" }))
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
		hl.bind(mainMod .. " + " .. k, hl.dsp.focus({ direction = d.dir }))
		hl.bind(mainMod .. " + SHIFT + " .. k, hl.dsp.window.swap({ direction = d.dir }))
		hl.bind(
			mainMod .. " + ALT + " .. k,
			hl.dsp.window.resize({ x = d.resize[1], y = d.resize[2], relative = true }),
			{ repeating = true }
		)
	end
end

-- Scroll workspaces & move/resize windows with mouse
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Numbered workspaces 1-10
for workspace = 1, 10 do
	local key = tostring(workspace % 10)
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = workspace }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = workspace }))
end

-- Hardware audio, brightness, and media controls (active even while locked)
if utils.has_cmd("wpctl") then
	hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
	hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })
	hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
	hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true })
end

if utils.has_cmd("brightnessctl") then
	hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
	hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })
end

if utils.has_cmd("playerctl") then
	hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
	hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
	hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
	hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
end

-- Shortcut bindings: begin (managed by Settings App).
-- Empty shortcuts are disabled and intentionally omitted.
local tideIpc = apps.tide_ipc
hl.bind(mainMod .. " + TAB", hl.dsp.exec_cmd(tideIpc .. " call overview toggle"))
hl.bind(mainMod .. " + bracketright", hl.dsp.exec_cmd(tideIpc .. " call tide swipeRight"))
hl.bind(mainMod .. " + bracketleft", hl.dsp.exec_cmd(tideIpc .. " call tide swipeLeft"))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(tideIpc .. " call tide showClock"))
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(tideIpc .. " call tide showTimer"))
hl.bind(mainMod .. " + SHIFT + M", hl.dsp.exec_cmd(tideIpc .. " call tide togglePlayer"))
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd(tideIpc .. " call tide toggleControlCenter"))
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd(tideIpc .. " call tide togglePowerMenu"))
hl.bind(mainMod .. " + Escape", hl.dsp.exec_cmd(tideIpc .. " call tide lockScreen"))
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd(tideIpc .. " call tide toggleNotificationCenter"))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd(tideIpc .. " call tide toggleWallpaperPicker"))
hl.bind(mainMod .. " + slash", hl.dsp.exec_cmd(tideIpc .. " call tide toggleApplicationLauncher"))
hl.bind(mainMod .. " + O", hl.dsp.exec_cmd(tideIpc .. " call tide toggleFileShelf"))
hl.bind(mainMod .. " + SHIFT + V", hl.dsp.exec_cmd(tideIpc .. " call tide toggleClipboard"))
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd(tideIpc .. " call tide toggleWeather"))
hl.bind(mainMod .. " + SHIFT + C", hl.dsp.exec_cmd(tideIpc .. " call tide toggleCalendar"))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.exec_cmd(tideIpc .. " call island toggle"))
-- Shortcut bindings: end.
