-- https://wiki.hypr.land/configuring/core/autostart/
hl.on("hyprland.start", function()
	hl.exec_cmd('PATH="/usr/local/bin:/usr/bin:/bin:/usr/local/sbin:/usr/sbin:/sbin:${PATH:-}"; export PATH; config_home="${XDG_CONFIG_HOME:-$HOME/.config}"; command -v quickshell >/dev/null 2>&1 && exec quickshell --no-duplicate --path "$config_home/hypr/qml"')
	hl.exec_cmd('PATH="/usr/local/bin:/usr/bin:/bin:/usr/local/sbin:/usr/sbin:/sbin:${PATH:-}"; export PATH; config_home="${XDG_CONFIG_HOME:-$HOME/.config}"; cache_dir="${XDG_CACHE_HOME:-$HOME/.cache}"; wallpaper_file="$cache_dir/current_wallpaper"; if [ -r "$wallpaper_file" ]; then IFS= read -r wallpaper < "$wallpaper_file"; if [ -n "$wallpaper" ]; then sh "$config_home/hypr/qml/bin/set-wallpaper" "$wallpaper"; fi; fi')
end)
