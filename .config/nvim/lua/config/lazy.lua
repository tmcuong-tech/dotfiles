local uv = vim.uv or vim.loop
local lazypath = vim.fs.joinpath(vim.fn.stdpath("data"), "lazy", "lazy.nvim")

-- Plugin manager for installing, loading, and updating Neovim plugins.
-- folke/lazy.nvim
if not uv.fs_stat(lazypath) then
	if vim.fn.executable("git") == 0 then
		vim.api.nvim_echo({
			{ "Git is required to bootstrap lazy.nvim.\n", "ErrorMsg" },
			{ "Install Git, make sure it is on PATH, then restart Neovim.\n", "WarningMsg" },
			{ "Press any key to exit..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end

	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end

vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
	spec = { { import = "plugins" } },
	defaults = {
		lazy = false,
		version = false,
	},
	install = { colorscheme = { "gruvbox", "habamax" } },
	checker = {
		enabled = true, -- check for plugin updates periodically
		notify = false, -- notify on update
	}, -- automatically check for plugin updates
	-- No plugin in this config uses LuaRocks, and hererocks is unavailable on
	-- some platforms (notably Windows). Disabling it keeps startup clean.
	rocks = { enabled = false },
	performance = {
		rtp = {
			-- disable some rtp plugins
			disabled_plugins = {
				"gzip",
				"netrwPlugin",
				-- "matchit",
				-- "matchparen",
				"tarPlugin",
				"tohtml",
				"tutor",
				"zipPlugin",
			},
		},
	},
})
