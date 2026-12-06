-- User keymaps are loaded directly from init.lua.
-- Default keymaps that are always set: https://github.com
-- Add any additional keymaps here

local map = vim.keymap.set

-- Save files and provide a confirmed quit mapping.
map({ "i", "x", "n", "s" }, "<C-s>", "<cmd>w<CR><Esc>", { desc = "Save file" })
map("n", "q", "<cmd>confirm quit<CR>", { desc = "Quit with save confirmation" })
map("n", "<leader>qq", "<cmd>confirm qall<CR>", { desc = "Quit all with save confirmation" })

-- Windows
-- Splits
map("n", "|", "<cmd>vsplit<CR>", { desc = "Split Neovim window right" })
map("n", "<leader>|", "<C-W>v", { desc = "Split window right" })
map("n", "<leader>v", "<C-W>v", { desc = "Split window right" })
map("n", "<leader>-", "<C-W>s", { desc = "Split window below" })
map("n", "<leader>r", "<C-W>s", { desc = "Split window below" })

-- Close
map("n", "<leader>wd", "<C-W>c", { desc = "Delete window" })
map("n", "<leader>wo", "<C-W>o", { desc = "Close other windows" })

-- Move
map("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })

-- Resize
map("n", "<A-k>", "<cmd>resize +2<CR>", { desc = "Increase window height" })
map("n", "<A-j>", "<cmd>resize -2<CR>", { desc = "Decrease window height" })
map("n", "<A-h>", "<cmd>vertical resize -2<CR>", { desc = "Decrease window width" })
map("n", "<A-l>", "<cmd>vertical resize +2<CR>", { desc = "Increase window width" })
map("n", "<leader>w=", "<C-w>=", { desc = "Equalize window sizes" })

-- Swap & Move window position
map("n", "<leader>wx", "<C-w>x", { desc = "Swap with next window" })
map("n", "<leader>wH", "<C-w>H", { desc = "Move window to far left" })
map("n", "<leader>wJ", "<C-w>J", { desc = "Move window to very bottom" })
map("n", "<leader>wK", "<C-w>K", { desc = "Move window to very top" })
map("n", "<leader>wL", "<C-w>L", { desc = "Move window to far right" })

-- Buffer navigation lives with bufferline.nvim in lua/plugins/ui.lua so
-- Normal-mode Tab / Shift-Tab and Shift-h / Shift-l are mapped once.

-- Keep the cursor centered when scrolling & searching
map("n", "<C-d>", "<C-d>zz", { desc = "Scroll down centered" })
map("n", "<C-u>", "<C-u>zz", { desc = "Scroll up centered" })
map("n", "n", "nzzzv", { desc = "Next search result centered" })
map("n", "N", "Nzzzv", { desc = "Prev search result centered" })

-- Copy / Paste / Delete without losing copied content (Register)
map("x", "<leader>p", [["_dP]], { desc = "Paste without overwriting register" })
map({ "n", "v" }, "<leader>y", [["+y]], { desc = "Yank to system clipboard" })
map("n", "<leader>Y", [["+Y]], { desc = "Yank line to system clipboard" })
map({ "n", "v" }, "<leader>D", [["_d]], { desc = "Delete without yanking" })

-- Select entire file
map("n", "<C-a>", "gg<S-v>G", { desc = "Select all" })

-- Buffer navigation is provided by bufferline.nvim in lua/plugins/ui.lua so
-- Shift-h / Shift-l are not mapped twice.

-- Project and UI helpers
map("n", "<leader>pr", function()
	vim.api.nvim_set_current_dir(require("config.util").root())
end, { desc = "Change to project root" })
map("n", "<leader>uw", require("config.toggle").wrap, { desc = "Toggle wrap" })
map("n", "<leader>us", require("config.toggle").spell, { desc = "Toggle spell checking" })
