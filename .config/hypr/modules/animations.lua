-- Smooth Hyprland animations (Lua API 0.55+).
-- Uses bezier curves only so it stays compatible across Hyprland 0.55, 0.56, and 0.57+.
-- Tide Island's own layer animations are disabled in windowrules.lua so QML
-- morph transitions stay sharp and never stretch blur regions.
hl.config({
	animations = {
		enabled = true,
	},
})