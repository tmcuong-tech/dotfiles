-- Options are automatically loaded before lazy.nvim startup
-- General Neovim options live here.

local opt = vim.opt

-- Display & UI
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.termguicolors = true
opt.signcolumn = "yes"
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.wrap = false
opt.showmode = false
opt.laststatus = 3

-- Tab & Indent
opt.tabstop = 2
opt.shiftwidth = 2
opt.softtabstop = 2
opt.expandtab = true
opt.smartindent = true

-- search
opt.ignorecase = true
opt.smartcase = true
opt.incsearch = true
opt.hlsearch = true

-- splits windows
opt.splitright = true
opt.splitbelow = true

-- System, Clipboard, Storage
-- Only connect to the system clipboard when Neovim detected a working
-- provider. This keeps the config quiet on headless/minimal machines while
-- still working on Linux (wl-copy, xclip, ...) and Windows (win32yank, clip).
local clipboard = vim.fn["provider#clipboard#Executable"]()
if clipboard ~= "" then
	opt.clipboard = "unnamedplus"
end
opt.mouse = "a"
opt.undofile = true
opt.swapfile = false
opt.backup = false
opt.updatetime = 200
opt.timeoutlen = 300

-- Symbol & code completion
opt.list = true
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
opt.pumheight = 10
opt.conceallevel = 2

-- Use the current Neovim LSP defaults; keep diagnostics visible without
-- flooding every line with virtual text.
vim.diagnostic.config({
	underline = { severity = vim.diagnostic.severity.ERROR },
	severity_sort = true,
	float = { border = "rounded", source = "if_many" },
})
