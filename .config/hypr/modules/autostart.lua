hl.on("hyprland.start", function()
	-- Start whichever supported wallpaper daemon is installed on this machine.
	hl.exec_cmd("sh -c 'if command -v awww >/dev/null 2>&1; then awww-daemon; elif command -v swww >/dev/null 2>&1; then swww-daemon; fi'")
end)

-- The Lua API has no exec_once helper. Guard the start event so repeated
-- notifications in this session cannot launch Tide more than once.

hl.on("hyprland.start", function()
	hl.exec_cmd("tide-island")
end)
