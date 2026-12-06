return {
	-- Adds Neovim API type information and completion support while editing Lua.
	-- folke/lazydev.nvim
	{
		"folke/lazydev.nvim",
		ft = "lua",
		opts = {
			library = {
				{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
			},
		},
	},
	-- Installs external language servers, formatters, and other development tools.
	-- mason-org/mason.nvim
	{
		"mason-org/mason.nvim",
		cmd = "Mason",
		build = ":MasonUpdate",
		opts = { ui = { border = "rounded" } },
	},
	-- Installs configured formatter and linter tools through Mason.
	-- WhoIsSethDaniel/mason-tool-installer.nvim
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = {
			-- Provides the tool installer registry and installation manager.
			-- mason-org/mason.nvim
			"mason-org/mason.nvim",
		},
		opts = {
			ensure_installed = {
				"stylua",
				"clang-format",
				"ruff",
				"shfmt",
				"prettier",
				"google-java-format",
				"shellcheck",
				"cpplint",
				"sql-formatter",
				"hadolint",
				"yamllint",
				"markdownlint",
			},
		},
	},
	-- Configures Neovim's built-in LSP client for language servers.
	-- neovim/nvim-lspconfig
	{
		"neovim/nvim-lspconfig",
		event = { "BufReadPre", "BufNewFile" },
		dependencies = {
			-- Provides completion capabilities for language servers.
			-- saghen/blink.cmp
			"saghen/blink.cmp",
			{
				-- Bridges Mason-installed servers to nvim-lspconfig.
				-- mason-org/mason-lspconfig.nvim
				"mason-org/mason-lspconfig.nvim",
				dependencies = {
					-- Installs and manages the language server executables.
					-- mason-org/mason.nvim
					"mason-org/mason.nvim",
				},
			},
		},
		config = function()
			require("config.lsp").setup()
		end,
	},
	-- Formats buffers with configured external formatters, including on save.
	-- stevearc/conform.nvim
	{
		"stevearc/conform.nvim",
		event = { "BufWritePre" },
		cmd = { "ConformInfo" },
		keys = {
			{
				"<leader>cf",
				function()
					require("conform").format({ async = true, lsp_format = "fallback" })
				end,
				mode = { "n", "v" },
				desc = "Format buffer",
			},
		},
		opts = {
			formatters_by_ft = {
				lua = { "stylua" },
				c = { "clang_format" },
				cpp = { "clang_format" },
				java = { "google-java-format" },
				python = { "ruff_format", "ruff_organize_imports" },
				rust = { "rustfmt" },
				sh = { "shfmt" },
				bash = { "shfmt" },
				json = { "prettier" },
				jsonc = { "prettier" },
				markdown = { "prettier" },
				yaml = { "prettier" },
				html = { "prettier" },
				css = { "prettier" },
				scss = { "prettier" },
				javascript = { "prettier" },
				javascriptreact = { "prettier" },
				typescript = { "prettier" },
				typescriptreact = { "prettier" },
				sql = { "sql_formatter" },
				toml = { "taplo" },
			},
			format_on_save = { timeout_ms = 1000, lsp_format = "fallback" },
		},
	},
	-- Runs configured linters and publishes their results as Neovim diagnostics.
	-- mfussenegger/nvim-lint
	{
		"mfussenegger/nvim-lint",
		event = { "BufReadPre", "BufNewFile" },
		config = function()
			local lint = require("lint")
			lint.linters_by_ft = {
				c = { "cpplint" },
				cpp = { "cpplint" },
				python = { "ruff" },
				sh = { "shellcheck" },
				bash = { "shellcheck" },
				yaml = { "yamllint" },
				markdown = { "markdownlint" },
				dockerfile = { "hadolint" },
			}
			vim.api.nvim_create_autocmd({ "BufWritePost", "InsertLeave" }, {
				group = vim.api.nvim_create_augroup("user_lint", { clear = true }),
				callback = function()
					lint.try_lint()
				end,
			})
		end,
	},
}
