return {
	-- Gruvbox
	{
		"ellisonleao/gruvbox.nvim",
		priority = 1000,
		opts = {
			contrast = "hard", -- "hard", "soft" or empty string
			transparent_mode = false,
		},
	},

	-- OneDark
	{
		"navarasu/onedark.nvim",
		priority = 1000,
		opts = {
			style = "darker", -- "dark", "darker", "cool", "deep", "warm", "warmer"
			transparent = false,
		},
	},

	-- Catppuccin
	{
		"catppuccin/nvim",
		name = "catppuccin",
		priority = 1000,
		opts = {
			flavour = "mocha", -- "latte", "frappe", "macchiato", "mocha"
			transparent_background = false,
		},
	},

	-- TokyoNight (Default in LazyVim)
	{
		"folke/tokyonight.nvim",
		priority = 1000,
		opts = {
			style = "night", -- "storm", "moon", "night", "day"
			transparent = false,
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
