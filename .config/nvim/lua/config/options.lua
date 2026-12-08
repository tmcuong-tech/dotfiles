-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

local opt = vim.opt

-- UI
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.termguicolors = true
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.wrap = false
opt.showmode = false
opt.pumheight = 10
opt.cmdheight = 1
opt.laststatus = 3

opt.list = true
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- Tabs and Indentation
opt.tabstop = 2
opt.shiftwidth = 2
opt.softtabstop = 2
opt.expandtab = true
opt.smartindent = true
opt.autoindent = true

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true
opt.inccommand = "split"

-- Split Windows
opt.splitright = true
opt.splitbelow = true

-- Files & History
opt.swapfile = false
opt.backup = false
opt.undofile = true

-- Central, writable undo directory (avoids read-only project dirs)
local undo_dir = vim.fn.stdpath("state") .. "/undo"
vim.fn.mkdir(undo_dir, "p")
opt.undodir = undo_dir

opt.autoread = true
opt.confirm = true

-- Behavior and Perf
opt.clipboard = vim.env.SSH_CONNECTION and "" or "unnamedplus"
opt.mouse = "a"
opt.updatetime = 250
opt.timeoutlen = 300
opt.completeopt = { "menu", "menuone", "noselect" }
opt.iskeyword:append("-")
opt.backspace = "indent,eol,start"
