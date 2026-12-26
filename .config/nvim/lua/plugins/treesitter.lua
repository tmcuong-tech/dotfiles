return {
	-- Nvim-Treesitter (only config, data & document parsers; no programming languages)
	{
		"nvim-treesitter/nvim-treesitter",
		opts = function(_, opts)
			opts.ensure_installed = {
				-- System & Config
				"vim",
				"vimdoc",
				"query",
				"regex",

				-- Data & Documents
				"json",
				"yaml",
				"toml",
				"xml",
				"markdown",
				"markdown_inline",
				"diff",
				"gitignore",
			}

			opts.highlight = {
				enable = true,
			}

			opts.indent = {
				enable = true,
			}
		end,
	},

	-- Disable code-structure helpers (functions, classes, parameters)
	{ "nvim-treesitter/nvim-treesitter-textobjects", enabled = false },
	{ "nvim-treesitter/nvim-treesitter-context", enabled = false },
}
