hl.on("hyprland.start", function()
	-- Start whichever supported wallpaper daemon is installed on this machine.
	hl.exec_cmd("sh -c 'if command -v awww >/dev/null 2>&1; then awww-daemon; elif command -v swww >/dev/null 2>&1; then swww-daemon; fi'")
end)

hl.on("hyprland.start", function()
	-- Start the managed user service; systemctl start is safe when it is already active.
	hl.exec_cmd("systemctl --user start tide-island.service")
end)
