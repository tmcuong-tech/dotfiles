-- https://wiki.hypr.land/configuring/core/autostart/
hl.on("hyprland.start", function()
	hl.exec_cmd('PATH="/usr/local/bin:/usr/bin:/bin:/usr/local/sbin:/usr/sbin:/sbin:${PATH:-}"; export PATH; config_home="${XDG_CONFIG_HOME:-$HOME/.config}"; command -v quickshell >/dev/null 2>&1 && exec quickshell --no-duplicate --path "$config_home/hypr/qml"')
end)
