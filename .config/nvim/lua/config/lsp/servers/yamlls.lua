-- Provides YAML language features through yaml-language-server.
-- Server defaults are defined by neovim/nvim-lspconfig.
return {
	settings = {
		yaml = {
			keyOrdering = false,
			format = { enable = true },
			validate = true,
			schemaStore = {
				-- Use schemastore for common YAML schemas.
				enable = true,
				url = "https://www.schemastore.org/api/json/catalog.json",
			},
		},
	},
}
