-- Server settings match neovim/nvim-lspconfig's official Pyright defaults.
return {
	settings = {
		pyright = {
			disableTaggedHints = true,
		},
		python = {
			analysis = {
				autoSearchPaths = true,
				useLibraryCodeForTypes = true,
				diagnosticMode = "openFilesOnly",
			},
		},
	},
}
