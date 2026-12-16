-- https://wiki.hypr.land/configuring/core/config-options/
local theme = require("modules.theme")

hl.config({
	general = {
		gaps_in = 5,
		gaps_out = 20,

		border_size = 0,

		col = {
			active_border = { colors = theme.activeBorder, angle = 45 },
			inactive_border = theme.inactiveBorder,
		},

		-- Enable resizing windows by dragging borders or gaps.
		resize_on_border = false,

		-- Read the tearing documentation before enabling this.
		allow_tearing = false,

		layout = "dwindle",
	},

	decoration = {
		rounding = 10,
		rounding_power = 2,

		-- Opacity for focused and unfocused windows.
		active_opacity = 0.90,
		inactive_opacity = 0.75,

		shadow = {
			enabled = true,
			range = 4,
			render_power = 3,
			color = theme.shadow,
		},

		blur = {
			enabled = true,
			size = 8,
			passes = 3,
			vibrancy = 0.25,
		},
	},
})
