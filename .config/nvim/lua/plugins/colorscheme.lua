return {
	-- Applies the Gruvbox dark color palette across Neovim.
	-- ellisonleao/gruvbox.nvim
	{
		"ellisonleao/gruvbox.nvim",
		priority = 1000,
		lazy = false,
		opts = {
			contrast = "hard",
			transparent_mode = false,
		},
		config = function(_, opts)
			require("gruvbox").setup(opts)
			vim.o.background = "dark"
			vim.cmd.colorscheme("gruvbox")
		end,
	},
}
