local group = vim.api.nvim_create_augroup("user_autocmds", { clear = true })

vim.api.nvim_create_autocmd("TextYankPost", {
	group = group,
	callback = function()
		vim.highlight.on_yank()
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
