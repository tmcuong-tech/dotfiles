-- Returns the directory to scope file browsers to.
--
-- Unlike the project root, this never walks up to a parent directory: it uses
-- the directory of the current buffer so `nvim ~/.config/nvim` keeps the
-- explorer inside that directory instead of falling back to the process cwd.
return function(buf)
	buf = buf or 0
	local name = vim.api.nvim_buf_get_name(buf)
	if name ~= "" then
		local path = vim.fn.fnamemodify(name, ":p")
		-- Opening a directory (e.g. `nvim ~/.config/nvim`) creates a buffer
		-- whose name is the directory itself.
		if vim.fn.isdirectory(path) == 1 then
			return path
		end
		return vim.fn.fnamemodify(path, ":h")
	end

	-- Unnamed buffer (e.g. a fresh buffer or the dashboard): keep the
	-- directory passed on the command line instead of $PWD.
	for _, arg in ipairs(vim.v.argv) do
		local path = vim.fn.fnamemodify(arg, ":p")
		if vim.fn.isdirectory(path) == 1 then
			return path
		end
	end

	return (vim.uv or vim.loop).cwd()
end
