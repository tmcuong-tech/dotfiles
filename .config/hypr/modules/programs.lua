-- Single place declaring which program does what. To use it:
--     local apps = require("modules.programs")

return {
	terminal = "ghostty", -- "alacritty", "ghostty", "kitty"
	file_manager = "nautilus --new-window", -- "thunar"
	browser = [[gtk-launch "$(xdg-settings get default-web-browser)"]],
}
