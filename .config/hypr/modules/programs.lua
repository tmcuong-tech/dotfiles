-- Single place declaring which program does what. To use it:
--     local apps = require("modules.programs")

return {
	terminal = "alacritty", -- "alacritty", "ghosty", "kitty"
	file_manager = "nautilus --new-window", -- "thunar"
	browser = [[gtk-launch "$(xdg-settings get default-web-browser)"]],
}
