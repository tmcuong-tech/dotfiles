return {
	-- Mason: Language servers, formatters & linters
	{
		"mason-org/mason.nvim",
		opts = {
			ensure_installed = {
				-- Lua (Neovim config)
				"lua-language-server",
				"stylua",

				-- C / C++
				"clangd",
				"clang-format",

				-- Rust
				"rust-analyzer",

				-- Python
				"basedpyright",
				"ruff",

				-- Java
				"jdtls",
				"google-java-format",

				-- SQL
				"sqls",
				"sqlfluff",

				-- Shell / Bash
				"bash-language-server",
				"shfmt",
				"shellcheck",
			},
		},
	},

	-- LSP Config
	{
		"neovim/nvim-lspconfig",
		opts = {
			diagnostics = {
				underline = true,
				update_in_insert = false,
				severity_sort = true,
				virtual_text = false,
				float = {
					border = "rounded",
					source = "always",
				},
				signs = {
					text = {
						[vim.diagnostic.severity.ERROR] = " ",
						[vim.diagnostic.severity.WARN] = " ",
						[vim.diagnostic.severity.HINT] = " ",
						[vim.diagnostic.severity.INFO] = " ",
					},
				},
			},
			inlay_hints = {
				enabled = true,
			},
			servers = {
				-- C / C++
				clangd = {
					cmd = {
						"clangd",
						"--background-index",
						"--clang-tidy",
						"--header-insertion=iwyu",
						"--completion-style=detailed",
						"--function-arg-placeholders=1",
					},
				},

				-- Python
				basedpyright = {
					settings = {
						basedpyright = {
							analysis = {
								typeCheckingMode = "standard", -- "off", "basic", "standard", "strict"
								autoSearchPaths = true,
								useLibraryCodeForTypes = true,
							},
						},
					},
				},
				ruff = {},

				-- Shell / Bash
				bashls = {},

				-- SQL
				sqls = {},
			},
		},
	},

	-- Inline Diagnostics: Hiển thị lỗi/cảnh báo nhiều dòng gọn đẹp ngay dưới dòng code
	{
		"rachartier/tiny-inline-diagnostic.nvim",
		event = "LspAttach",
		priority = 1000,
		opts = {
			preset = "modern",
			options = {
				show_source = {
					enabled = true,
					if_many = true,
				},
				multilines = {
					enabled = true,
					always_show = false,
				},
			},
		},
	},

	-- Conform: Auto-format on save
	{
		"stevearc/conform.nvim",
		opts = {
			formatters_by_ft = {
				c = { "clang-format" },
				cpp = { "clang-format" },
				rust = { "rustfmt" },
				python = { "ruff_format", "ruff_organize_imports" },
				java = { "google-java-format" },
				sql = { "sqlfluff" },
				sh = { "shfmt" },
				bash = { "shfmt" },
			},
		},
	},

	-- Nvim-lint: Extra linters
	{
		"mfussenegger/nvim-lint",
		opts = {
			linters_by_ft = {
				sh = { "shellcheck" },
				bash = { "shellcheck" },
				sql = { "sqlfluff" },
			},
			linters = {
				shellcheck = {
					condition = function()
						return vim.fn.executable("shellcheck") == 1
					end,
				},
				sqlfluff = {
					condition = function()
						return vim.fn.executable("sqlfluff") == 1
					end,
				},
			},
		},
	},
}
