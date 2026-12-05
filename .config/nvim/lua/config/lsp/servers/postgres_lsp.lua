-- Provides PostgreSQL SQL language features through the Language Server Protocol.
-- supabase-community/postgres-language-server
-- Server defaults are defined by neovim/nvim-lspconfig.
return {
	cmd = { "postgres-language-server", "lsp-proxy" },
	filetypes = { "sql" },
	root_markers = { "postgres-language-server.jsonc" },
	workspace_required = true,
}
