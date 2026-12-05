local M = {}

function M.wrap()
	vim.wo.wrap = not vim.wo.wrap
end

function M.spell()
	vim.wo.spell = not vim.wo.spell
end

return M
