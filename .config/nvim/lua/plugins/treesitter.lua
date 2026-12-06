return {
	-- 1. Nvim-Treesitter
	{
		"nvim-treesitter/nvim-treesitter",
		opts = function(_, opts)
			opts.ensure_installed = opts.ensure_installed or {}
			vim.list_extend(opts.ensure_installed, {
				-- Language Programing
				"c",
				"cpp",
				"rust",
				"python",
				"java",
				"sql",
				"bash",

				-- System and Config
				"lua",
				"luadoc",
				"vim",
				"vimdoc",
				"query",
				"regex",

				-- Data and Documents
				"json",
				"yaml",
				"toml",
				"xml",
				"markdown",
				"markdown_inline",
				"dockerfile",
				"gitignore",
			})

			opts.highlight = {
				enable = true,
			}

			opts.indent = {
				enable = true,
			}
		end,
	},

	-- Treesitter Textobjects
	{
		"nvim-treesitter/nvim-treesitter-textobjects",
		event = "VeryLazy",
		opts = {
			move = {
				enable = true,
				set_jumps = true,
				keys = {
					goto_next_start = {
						["]f"] = "@function.outer",
						["]c"] = "@class.outer",
						["]a"] = "@parameter.inner",
					},
					goto_next_end = { ["]F"] = "@function.outer", ["]C"] = "@class.outer", ["]A"] = "@parameter.inner" },
					goto_previous_start = {
						["[f"] = "@function.outer",
						["[c"] = "@class.outer",
						["[a"] = "@parameter.inner",
					},
					goto_previous_end = {
						["[F"] = "@function.outer",
						["[C"] = "@class.outer",
						["[A"] = "@parameter.inner",
					},
				},
			},
		},
	},

	-- Treesitter Context
	{
		"nvim-treesitter/nvim-treesitter-context",
		event = "LazyFile",
		opts = {
			mode = "cursor",
			max_lines = 3,
		},
		keys = {
			{
				"<leader>ut",
				function()
					local tsc = require("treesitter-context")
					tsc.toggle()
				end,
				desc = "Toggle Treesitter Context",
			},
		},
	},
}
