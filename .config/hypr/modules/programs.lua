-- Commands used by keybinds.lua.
return {
	terminal = "ghostty", -- "ghostty" "kitty" "alacritty"
	file_manager = "nautilus",
	browser = "xdg-open https://",
	screenshot_region = "flameshot gui", -- hyprshot -m region
	screenshot_output = "hyprshot -m output",
	-- Select the same config path used by tide-island's launcher.
	tide_ipc = [[quickshell ipc --any-display --newest -p "${TIDE_ISLAND_QML_PATH:-$HOME/.config/qml}"]],
}
