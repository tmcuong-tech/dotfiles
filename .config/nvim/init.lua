-- nvim-treesitter (main branch) and the vim.lsp.config API used below require
-- Neovim 0.12+. Stop early with a clear message on older versions instead of
-- failing later with hard-to-read plugin errors.
if vim.fn.has("nvim-0.12") == 0 then
	local version = vim.version()
	vim.api.nvim_echo({
		{ "This Neovim configuration requires Neovim 0.12.0 or newer.\n", "ErrorMsg" },
		{
			("Detected: %d.%d.%d\n"):format(version.major, version.minor, version.patch),
			"WarningMsg",
		},
		{ "Upgrade Neovim, then restart.\n", "WarningMsg" },
	}, true, {})
	return
end

-- Set leaders before loading plugins so key specs use the expected prefix.
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.lazy")
