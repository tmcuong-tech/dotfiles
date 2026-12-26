return {
	-- Autocompletion (blink.cmp - no LSP source)
	{
		"saghen/blink.cmp",
		opts = function(_, opts)
			opts.keymap = {
				preset = "default",
				["<CR>"] = { "accept", "fallback" },
				["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
				["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
			}
			opts.completion = vim.tbl_deep_extend("force", opts.completion or {}, {
				menu = {
					border = "rounded",
					winhighlight = "Normal:NormalFloat,FloatBorder:FloatBorder,CursorLine:PmenuSel,Search:None",
				},
				documentation = {
					auto_show = true,
					auto_show_delay_ms = 200,
					window = { border = "rounded" },
				},
			})
			opts.sources = opts.sources or {}
			opts.sources.default = { "path", "snippets", "buffer" }
		end,
	},

	-- Auto Pairs
	{
		"nvim-mini/mini.pairs",
		opts = {
			modes = { insert = true, command = true, terminal = false },
			skip_next = [=[[%w%%%'%[%"%.%`%$]]=],
			skip_ts = { "string" },
			skip_unbalanced = true,
			markdown = true,
		},
	},

	-- Surround
	{
		"nvim-mini/mini.surround",
		opts = {
			mappings = {
				add = "gsa",
				delete = "gsd",
				find = "gsf",
				find_left = "gsF",
				highlight = "gsh",
				replace = "gsr",
				update_n_lines = "gsn",
			},
		},
	},

	-- Comments
	{
		"folke/ts-comments.nvim",
		event = "VeryLazy",
		opts = {},
	},

	-- Text Objects
	{
		"nvim-mini/mini.ai",
		event = "VeryLazy",
		opts = {
			n_lines = 500,
		},
	},
}
