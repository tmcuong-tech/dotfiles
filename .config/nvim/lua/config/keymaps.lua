-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.keymap.set

-- General & File Operations
map({ "i", "x", "n", "s" }, "<C-s>", "<cmd>w<CR><Esc>", { desc = "Save file" })
map("n", "q", "<cmd>confirm quit<CR>", { desc = "Quit with save confirmation" })
map("n", "<leader>qq", "<cmd>confirm qall<CR>", { desc = "Quit all with save confirmation" })
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })
map("n", "<C-a>", "gg<S-v>G", { desc = "Select all" })

-- Movement & Editing
map({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true, desc = "Down" })
map({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true, desc = "Up" })

-- Keep cursor centered when scrolling & searching
map("n", "<C-d>", "<C-d>zz", { desc = "Scroll down centered" })
map("n", "<C-u>", "<C-u>zz", { desc = "Scroll up centered" })
map("n", "n", "nzzzv", { desc = "Next search result centered" })
map("n", "N", "Nzzzv", { desc = "Prev search result centered" })

-- Move lines & blocks up/down
map("n", "<A-j>", "<cmd>m .+1<CR>==", { desc = "Move line down" })
map("n", "<A-k>", "<cmd>m .-2<CR>==", { desc = "Move line up" })
map("i", "<A-j>", "<Esc><cmd>m .+1<CR>==gi", { desc = "Move line down" })
map("i", "<A-k>", "<Esc><cmd>m .-2<CR>==gi", { desc = "Move line up" })
map("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Stay in indent mode
map("v", "<", "<gv", { desc = "Indent left" })
map("v", ">", ">gv", { desc = "Indent right" })

-- Join lines while keeping cursor position
map("n", "J", "mzJ`z", { desc = "Join lines keeping cursor position" })

-- Registers & Clipboard
map("x", "<leader>p", [["_dP]], { desc = "Paste without overwriting register" })
map({ "n", "v" }, "<leader>y", [["+y]], { desc = "Yank to system clipboard" })
map("n", "<leader>Y", [["+Y]], { desc = "Yank line to system clipboard" })
map({ "n", "v" }, "<leader>D", [["_d]], { desc = "Delete without yanking" })

-- Windows Management
-- Splits
map("n", "|", "<cmd>vsplit<CR>", { desc = "Split window right" })
map("n", "<leader>|", "<C-W>v", { desc = "Split window right" })
map("n", "<leader>v", "<C-W>v", { desc = "Split window right" })
map("n", "<leader>-", "<C-W>s", { desc = "Split window below" })
map("n", "<leader>r", "<C-W>s", { desc = "Split window below" })

-- Close
map("n", "<leader>wd", "<C-W>c", { desc = "Delete window" })
map("n", "<leader>wo", "<C-W>o", { desc = "Close other windows" })

-- Move focus
map("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })

-- Resize
map("n", "<C-Up>", "<cmd>resize +2<CR>", { desc = "Increase window height" })
map("n", "<C-Down>", "<cmd>resize -2<CR>", { desc = "Decrease window height" })
map("n", "<C-Left>", "<cmd>vertical resize -2<CR>", { desc = "Decrease window width" })
map("n", "<C-Right>", "<cmd>vertical resize +2<CR>", { desc = "Increase window width" })
map("n", "<leader>w=", "<C-w>=", { desc = "Equalize window sizes" })

-- Swap & Move window position
map("n", "<leader>wx", "<C-w>x", { desc = "Swap with next window" })
map("n", "<leader>wH", "<C-w>H", { desc = "Move window to far left" })
map("n", "<leader>wJ", "<C-w>J", { desc = "Move window to very bottom" })
map("n", "<leader>wK", "<C-w>K", { desc = "Move window to very top" })
map("n", "<leader>wL", "<C-w>L", { desc = "Move window to far right" })

-- Buffers management
map("n", "<leader>bd", "<cmd>bdelete<CR>", { desc = "Delete buffer" })
map("n", "<leader>bD", "<cmd>bdelete!<CR>", { desc = "Force delete buffer" })
map("n", "<Tab>", "<cmd>bnext<cr>", { desc = "Next Buffer" })
map("n", "<S-Tab>", "<cmd>bprevious<cr>", { desc = "Prev Buffer" })
map("n", "<F2>", "<cmd>bfirst<cr>", { desc = "First Buffer" })
map("n", "<F3>", "<cmd>blast<cr>", { desc = "Last Buffer" })

-- Diagnostics & Terminal
map("n", "]d", function()
  vim.diagnostic.jump({ count = 1, float = true })
end, { desc = "Next diagnostic" })
map("n", "[d", function()
  vim.diagnostic.jump({ count = -1, float = true })
end, { desc = "Previous diagnostic" })
map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line diagnostics" })

-- File explorer: stay inside the directory nvim was started with
-- (e.g. `nvim ~/project/lua/`) instead of jumping to the LazyVim root,
-- which for a folder named `lua` resolves to its parent.
local function explorer_cwd()
  local args = vim.fn.argv()
  if #args == 1 and vim.fn.isdirectory(args[1]) == 1 then
    return vim.fn.fnamemodify(args[1], ":p")
  end

  local name = vim.api.nvim_buf_get_name(0)
  if name ~= "" and vim.fn.isdirectory(name) == 1 then
    return vim.fn.fnamemodify(name, ":p")
  end

  return LazyVim.root()
end

vim.keymap.set("n", "<leader>e", function()
  Snacks.explorer({ cwd = explorer_cwd() })
end, { desc = "Explorer (folder nvim opened)" })

-- Exit terminal mode
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })
