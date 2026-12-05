-- These completion and encoding capabilities are provided by the upstream
-- clangd configuration in neovim/nvim-lspconfig.
return {
	capabilities = {
		textDocument = {
			completion = { editsNearCursor = true },
		},
		offsetEncoding = { "utf-8", "utf-16" },
	},
}
