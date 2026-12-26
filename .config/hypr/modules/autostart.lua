-- Session autostart with cross-machine guards and single-instance safety.
local apps = require("modules.programs")
local utils = require("modules.utils")

hl.on("hyprland.start", function()
	-- Sync Wayland/Hyprland session variables to D-Bus (and systemd when present)
	-- so portals, PipeWire, screen sharing, and Tide Island's dbus-monitor hooks
	-- work on both systemd and non-systemd distributions.
	hl.exec_cmd(
		"command -v dbus-update-activation-environment >/dev/null 2>&1 && "
			.. "(dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP XDG_SESSION_TYPE XDG_SESSION_DESKTOP HYPRLAND_INSTANCE_SIGNATURE >/dev/null 2>&1 "
			.. "|| dbus-update-activation-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP XDG_SESSION_TYPE XDG_SESSION_DESKTOP HYPRLAND_INSTANCE_SIGNATURE >/dev/null 2>&1)"
	)

	-- Wallpaper backend used by Tide Island (prefers awww-daemon, falls back to swww-daemon).
	if apps.wallpaper_daemon then
		local proc = apps.wallpaper_daemon:match("([^/]+)$") or apps.wallpaper_daemon
		hl.exec_cmd(utils.exec_once_guarded(proc, apps.wallpaper_daemon))
	end

	-- Start Tide Island once (checks PATH and ~/.local/bin; falls back to resolved QML dir).
	local launcher = utils.resolve_cmd("tide-island")
	if launcher then
		hl.exec_cmd(utils.shell_quote(launcher))
	elseif utils.has_cmd(apps.quickshell) and utils.file_exists(apps.tide_qml_dir .. "/shell.qml") then
		local start_cmd = utils.shell_quote(apps.quickshell) .. " -p " .. utils.shell_quote(apps.tide_qml_dir)
		hl.exec_cmd(
			"pgrep -u \"$(id -u)\" -f "
				.. utils.shell_quote(apps.quickshell .. " -p " .. apps.tide_qml_dir)
				.. " >/dev/null 2>&1 || ("
				.. start_cmd
				.. ")"
		)
	end

	-- Polkit authentication agent for pkexec, TLP power mode changes, and mounting.
	if apps.polkit_agent then
		local proc = apps.polkit_agent:match("([^/]+)$") or apps.polkit_agent
		hl.exec_cmd(utils.exec_once_guarded(proc, apps.polkit_agent))
	end

	-- Input method daemon (optional, only if installed on this machine).
	if utils.has_cmd("fcitx5") then
		hl.exec_cmd(utils.exec_once_guarded("fcitx5", "fcitx5 -d --replace"))
	end

	-- Idle daemon (optional, only if both binary and config file exist).
	if utils.has_cmd("hypridle") and utils.file_exists(utils.config_dir() .. "/hypr/hypridle.conf") then
		hl.exec_cmd(utils.exec_once_guarded("hypridle", "hypridle"))
	end
end)
