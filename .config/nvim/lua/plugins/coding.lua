return {
	-- Provides completion from LSP, paths, snippets, and the current buffer.
	-- saghen/blink.cmp
	{
		"saghen/blink.cmp",
		dependencies = {
			-- Shared utility library used by blink.cmp.
			-- saghen/blink.lib
			"saghen/blink.lib",
			-- Supplies community snippets for supported filetypes.
			-- rafamadriz/friendly-snippets
			"rafamadriz/friendly-snippets",
		},
		version = "*",
		build = function()
			require("blink.cmp").build():pwait()
		end,
		opts = {
			keymap = {
				preset = "default",
				["<Down>"] = { "select_next", "fallback" },
				["<Tab>"] = { "select_and_accept", "snippet_forward", "fallback" },
				["<CR>"] = { "select_and_accept", "fallback" },
			},
			cmdline = {
				keymap = {
					["<Up>"] = { "select_prev", "fallback" },
					["<Down>"] = { "select_next", "fallback" },
				},
				completion = {
					menu = {
						auto_show = function(ctx)
							return vim.fn.getcmdtype() == ":"
						end,
					},
				},
			},
			completion = {
				documentation = { auto_show = true },
			},
			sources = {
				default = { "lsp", "path", "snippets", "buffer" },
			},
		},
	},
	-- Automatically inserts matching closing brackets and quotes.
	-- windwp/nvim-autopairs
	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		opts = {},
	},
	-- Adds comment and uncomment motions for many languages.
	-- numToStr/Comment.nvim
	{
		"numToStr/Comment.nvim",
		event = { "BufReadPre", "BufNewFile" },
		opts = {},
	},
}
