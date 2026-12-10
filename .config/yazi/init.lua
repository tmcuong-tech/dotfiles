-- 1. Rounded full-screen border (new syntax)
require("full-border"):setup({
	set = ui.Border.ROUNDED,
})

-- 2. Show Git status beside the file name
require("git"):setup()

-- 3. Yatline status bar (Gruvbox Dark)
require("yatline"):setup({
	section_separator = { open = "", close = "" },
	part_separator = { open = "", close = "" },
	inverse_separator = { open = "", close = "" },

	style_a = {
		fg = "#282828",
		bg_mode = {
			normal = "#a89984",
			select = "#b8bb26",
			un_set = "#fe8019",
		},
	},
	style_b = { bg = "#504945", fg = "#ebdbb2" },
	style_c = { bg = "#3c3836", fg = "#a89984" },

	permissions_t_fg = "#83a598",
	permissions_r_fg = "#fabd2f",
	permissions_w_fg = "#fb4934",
	permissions_x_fg = "#b8bb26",
	permissions_s_fg = "#665c54",

	tab_width = 20,
	tab_use_inverse = false,

	selected = { icon = "  ", fg = "#fabd2f" },
	copied = { icon = "", fg = "#b8bb26" },
	cut = { icon = "", fg = "#fb4934" },

	total = { icon = "  ", fg = "#fabd2f" },
	succ = { icon = "", fg = "#b8bb26" },
	fail = { icon = "", fg = "#fb4934" },
	found = { icon = "  ", fg = "#83a598" },
	processed = { icon = "  ", fg = "#b8bb26" },

	show_background = false,
	display_header_line = true,
	display_status_line = true,
	component_positions = { "header", "tab", "status" },

	header_line = {
		left = {
			section_a = {
				{ type = "line", custom = false, name = "tabs", params = { "left" } },
			},
			section_b = {},
			section_c = {},
		},
		right = {
			section_a = {
				{ type = "string", custom = false, name = "date", params = { "%H:%M" } },
			},
			section_b = {
				{ type = "string", custom = false, name = "date", params = { "%d/%m" } },
			},
			section_c = {},
		},
	},

	status_line = {
		left = {
			section_a = {
				{ type = "string", custom = false, name = "tab_mode" },
			},
			section_b = {
				{ type = "string", custom = false, name = "hovered_size" },
			},
			section_c = {
				{ type = "string", custom = false, name = "hovered_path" },
				{ type = "coloreds", custom = false, name = "count" },
			},
		},
		right = {
			section_a = {
				{ type = "string", custom = false, name = "cursor_position" },
			},
			section_b = {
				{ type = "string", custom = false, name = "cursor_percentage" },
			},
			section_c = {
				{ type = "string", custom = false, name = "hovered_file_extension", params = { true } },
				{ type = "coloreds", custom = false, name = "permissions" },
			},
		},
	},
})
