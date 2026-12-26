-- Window and layer rules for Hyprland + Tide Island.

-- Let Tide Island handle its own panel morphing and rounded BackgroundEffect blur.
-- Without no_anim, Hyprland can scale the entire layer surface during QML resizes.
hl.layer_rule({
	name = "tide-island-native-morph",
	match = { namespace = "^tide-island$" },
	no_anim = true,
})

-- Prevent clients from maximizing themselves into awkward states.
hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },
	suppress_event = "maximize",
})

-- Prevent XWayland empty dragging surfaces from stealing focus.
hl.window_rule({
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},
	no_focus = true,
})

-- Tide Island Settings app (standalone Qt Quick window).
hl.window_rule({
	name = "tide-island-settings",
	match = {
		class = "^(tide-island-config-app|org\\.quickshell)$",
		title = "^(Settings|Tide Island Settings)$",
	},
	float = true,
	center = true,
	size = { 980, 680 },
})

-- Common floating utility dialogs and media viewers.
hl.window_rule({
	name = "utility-floats",
	match = {
		class = "^(pavucontrol|org\\.pulseaudio\\.pavucontrol|nm-connection-editor|blueman-manager|xdg-desktop-portal-gtk)$",
	},
	float = true,
	center = true,
})

hl.window_rule({
	name = "imv-float",
	match = { class = "^(imv)$" },
	float = true,
	center = true,
	size = "monitor_w*0.7 monitor_h*0.7",
})

hl.window_rule({
	name = "satty-float",
	match = { class = "^(com\\.gabm\\.satty)$" },
	float = true,
	center = true,
	size = { 1200, 800 },
})

-- Chromium/Electron Wayland touchpad scroll speed correction (~1 / 5.3).
hl.window_rule({
	name = "chromium-touchpad-scroll",
	match = { class = "^(google-chrome|chrome-.*|chromium|discord|code|Code|code-oss|Code - OSS)$" },
	scroll_touchpad = 0.19,
})
