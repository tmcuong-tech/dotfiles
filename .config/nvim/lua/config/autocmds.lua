local group = vim.api.nvim_create_augroup("user_autocmds", { clear = true })

-- When Neovim is started with `nvim <directory>`, align cwd to that directory.
-- This keeps explorer/pickers rooted at the directory the user intended to open,
-- even when Neovim was launched from a different shell cwd.
vim.api.nvim_create_autocmd("VimEnter", {
	group = group,
	callback = function()
		if vim.fn.argc() ~= 1 then
			return
		end
		local arg = vim.fn.argv(0)
		if type(arg) == "string" and arg ~= "" and vim.fn.isdirectory(arg) == 1 then
			local dir = vim.fs.normalize(vim.fn.fnamemodify(arg, ":p"))
			if (vim.uv or vim.loop).cwd() ~= dir then
				pcall(vim.api.nvim_set_current_dir, dir)
			end
		end
	end,
})

vim.api.nvim_create_autocmd("TextYankPost", {
	group = group,
	callback = function()
		local on_yank = (vim.hl and vim.hl.on_yank) or vim.highlight.on_yank
		on_yank()
	end,
})

vim.api.nvim_create_autocmd("CursorHold", {
	group = group,
	callback = function()
		vim.diagnostic.open_float(0, {
			scope = "cursor",
			focus = false,
			border = "rounded",
			source = "if_many",
		})
	end,
})
