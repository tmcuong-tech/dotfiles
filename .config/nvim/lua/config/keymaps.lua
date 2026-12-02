-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
local map = vim.keymap.set

-- Dùng buffer (phổ biến nhất)
map("n", "<C-Tab>", "<cmd>bnext<cr>", { desc = "Next buffer", silent = true })
map("n", "<S-Tab>", "<cmd>bprevious<cr>", { desc = "Previous buffer", silent = true })

-- map("n", "<Tab>", "<cmd>tabnext<cr>", { desc = "Next tab", silent = true })
-- map("n", "<S-Tab>", "<cmd>tabprevious<cr>", { desc = "Previous tab", silent = true })
