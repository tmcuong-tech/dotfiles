-- Disable LazyVim's built-in programming-language plugins (LSP, Mason, formatter, linter, diagnostics UI)
return {
	{ "mason-org/mason.nvim", enabled = false },
	{ "mason-org/mason-lspconfig.nvim", enabled = false },
	{ "neovim/nvim-lspconfig", enabled = false },
	{ "stevearc/conform.nvim", enabled = false },
	{ "mfussenegger/nvim-lint", enabled = false },
	{ "folke/lazydev.nvim", enabled = false },
	{ "folke/trouble.nvim", enabled = false },
}
