-- Portable Hyprland configuration (Lua API, Hyprland 0.55+).
-- Optional machine-local overrides live in ~/.config/hypr/custom/<module>.lua.

-- Ensure modules/ and custom/ resolve relative to this file even when launched
-- via `Hyprland -c /custom/path/hyprland.lua` or symlinked dotfiles.
local source = debug.getinfo(1, "S").source
if source and source:sub(1, 1) == "@" then
	local dir = source:sub(2):match("^(.*)/[^/]+$")
	if dir and dir ~= "" then
		local entry = dir .. "/?.lua;" .. dir .. "/?/init.lua;"
		if not package.path:find(dir .. "/?.lua", 1, true) then
			package.path = entry .. package.path
		end
	end
end

local function load(name)
	local ok, err = pcall(require, "modules." .. name)
	if not ok and print then
		print("[hyprland.lua] Failed to load modules." .. name .. ": " .. tostring(err))
	end
	if package.searchpath("custom." .. name, package.path) then
		local cok, cerr = pcall(require, "custom." .. name)
		if not cok and print then
			print("[hyprland.lua] Failed to load custom." .. name .. ": " .. tostring(cerr))
		end
	end
end

load("monitors")
load("env")
load("autostart")
load("look")
load("animations")
load("input")
load("keybinds")
load("windowrules")
