-- Visual layout, decoration, and global compositor behavior.
hl.config({
	general = {
		gaps_in = 5,
		gaps_out = 10,
		border_size = 0,
		layout = "dwindle",

		snap = {
			enabled = true,
			window_gap = 14,
			monitor_gap = 18,
			border_overlap = false,
		},

		resize_on_border = true,
		allow_tearing = false,
	},

	decoration = {
		-- rounding_power 2 is a circular arc, matching QML Rectangle corners.
		rounding = 20,
		rounding_power = 2,

		-- Keep wallpaper subtly visible through translucent windows with blur below.
		active_opacity = 0.70,
		inactive_opacity = 0.70,

		shadow = {
			enabled = false,
			range = 14,
			render_power = 3,
		},

		blur = {
			enabled = true,
			size = 6,
			passes = 2,
			ignore_opacity = true,
			new_optimizations = true,
			xray = true,
		},
	},

	dwindle = {
		preserve_split = true,
	},

	misc = {
		-- Keep a visible fallback if the wallpaper daemon or Tide Island fails
		-- during login instead of leaving an otherwise healthy session black.
		force_default_wallpaper = 0,
		disable_hyprland_logo = true,
		disable_splash_rendering = true,
	},

	-- Suppress update news and donation popups.
	ecosystem = {
		no_update_news = true,
		no_donation_nag = true,
	},
})
