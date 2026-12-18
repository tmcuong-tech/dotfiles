return {
	-- Gruvbox
	{
		"ellisonleao/gruvbox.nvim",
		priority = 1000,
		opts = {
			contrast = "hard", -- "hard", "soft" or empty string
			transparent_mode = true,
			overrides = {
				NormalFloat = { bg = "NONE" },
				FloatBorder = { bg = "NONE" },
			},
		},
	},

	-- OneDark
	{
		"navarasu/onedark.nvim",
		priority = 1000,
		opts = {
			style = "darker", -- "dark", "darker", "cool", "deep", "warm", "warmer"
			transparent = true,
			lualine = {
				transparent = true,
			},
		},
	},

	-- Catppuccin
	{
		"catppuccin/nvim",
		name = "catppuccin",
		priority = 1000,
		opts = {
			flavour = "mocha", -- "latte", "frappe", "macchiato", "mocha"
			transparent_background = true,
			float = {
				transparent = true,
			},
		},
	},

	-- TokyoNight (Default in LazyVim)
	{
		"folke/tokyonight.nvim",
		priority = 1000,
		opts = {
			style = "night", -- "storm", "moon", "night", "day"
			transparent = true,
			styles = {
				sidebars = "transparent",
				floats = "transparent",
			},
		},
	},

	-- Set active colorscheme
	{
		"LazyVim/LazyVim",
		opts = {
			colorscheme = "gruvbox", -- Change to: "gruvbox", "onedark", "catppuccin", "tokyonight"
		},
	},
}
