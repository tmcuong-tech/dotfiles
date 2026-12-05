-- Uses the official bash-language-server workspace scan pattern from
-- neovim/nvim-lspconfig, with GLOB_PATTERN available as an explicit override.
return {
	settings = {
		bashIde = {
			globPattern = vim.env.GLOB_PATTERN or "**/*@(.sh|.inc|.bash|.command)",
		},
	},
}
