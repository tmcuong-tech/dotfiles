-- Application and helper resolution with cross-machine fallbacks.
local utils = require("modules.utils")

local quickshell_bin = utils.first_cmd({
	"quickshell",
	"/usr/bin/quickshell",
	"/usr/local/bin/quickshell",
	"qs",
}, "/usr/bin/quickshell")

local tide_qml_dir = utils.first_existing_dir({
	os.getenv("TIDE_ISLAND_QML_PATH"),
	"/usr/share/tide-island",
	"/usr/local/share/tide-island",
	utils.data_dir() .. "/tide-island",
	utils.config_dir() .. "/qml",
}, "shell.qml", "/usr/share/tide-island")

local grim_region_fallback = [[sh -c 'command -v slurp >/dev/null 2>&1 || exit 1; geom=$(slurp) || exit 0; [ -n "$geom" ] || exit 0; if command -v wl-copy >/dev/null 2>&1; then grim -g "$geom" - | wl-copy; else dir="${HYPRSHOT_DIR:-$HOME/Screenshots}"; mkdir -p "$dir"; grim -g "$geom" "$dir/screenshot-$(date +%Y%m%d-%H%M%S).png"; fi']]
local grim_output_fallback = [[sh -c 'if command -v wl-copy >/dev/null 2>&1; then grim - | wl-copy; else dir="${HYPRSHOT_DIR:-$HOME/Screenshots}"; mkdir -p "$dir"; grim "$dir/screenshot-$(date +%Y%m%d-%H%M%S).png"; fi']]

return {
	quickshell = quickshell_bin,
	tide_qml_dir = tide_qml_dir,
	tide_ipc = utils.shell_quote(quickshell_bin) .. " ipc --any-display -p " .. utils.shell_quote(tide_qml_dir),

	terminal = utils.first_cmd({
		"ghostty",
		"kitty",
		"alacritty",
		"foot",
		"wezterm",
		"xterm",
	}, "kitty"),

	file_manager = utils.first_cmd({
		{ bin = "nautilus", cmd = "nautilus --new-window" },
		"thunar",
		"dolphin",
		"pcmanfm",
		"nemo",
	}, "nautilus --new-window"),

	browser = [[sh -c 'if command -v xdg-settings >/dev/null 2>&1 && command -v gtk-launch >/dev/null 2>&1; then b=$(xdg-settings get default-web-browser 2>/dev/null); if [ -n "$b" ]; then exec gtk-launch "$b"; fi; fi; if command -v xdg-open >/dev/null 2>&1; then exec xdg-open https://; fi; exit 1']],

	screenshot_region = utils.first_cmd({
		{ bin = "hyprshot", cmd = "hyprshot -m region" },
		{ bin = "grim", cmd = grim_region_fallback },
	}, "hyprshot -m region"),

	screenshot_output = utils.first_cmd({
		{ bin = "hyprshot", cmd = "hyprshot -m output" },
		{ bin = "grim", cmd = grim_output_fallback },
	}, "hyprshot -m output"),

	wallpaper_daemon = utils.first_cmd({
		"awww-daemon",
		"swww-daemon",
	}, nil),

	polkit_agent = utils.first_cmd({
		"hyprpolkitagent",
		"/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1",
		"/usr/lib/polkit-kde-authentication-agent-1",
		"/usr/libexec/polkit-gnome-authentication-agent-1",
		"/usr/libexec/polkit-kde-authentication-agent-1",
		"/usr/lib/x86_64-linux-gnu/polkit-gnome/polkit-gnome-authentication-agent-1",
		"/usr/lib/x86_64-linux-gnu/libexec/polkit-kde-authentication-agent-1",
		"/usr/lib/aarch64-linux-gnu/polkit-gnome/polkit-gnome-authentication-agent-1",
		"/usr/lib/aarch64-linux-gnu/libexec/polkit-kde-authentication-agent-1",
		"/usr/lib/mate-polkit/polkit-mate-authentication-agent-1",
	}, nil),
}
