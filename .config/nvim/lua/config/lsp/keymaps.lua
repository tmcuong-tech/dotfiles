local M = {}

function M.on_attach(ev)
	local map = function(lhs, rhs, desc)
		vim.keymap.set("n", lhs, rhs, { buffer = ev.buf, desc = "LSP: " .. desc })
	end

	map("gd", vim.lsp.buf.definition, "Go to definition")
	map("gD", vim.lsp.buf.declaration, "Go to declaration")
	map("gr", vim.lsp.buf.references, "References")
	map("gi", vim.lsp.buf.implementation, "Go to implementation")
	map("K", vim.lsp.buf.hover, "Hover documentation")
	map("<leader>ca", vim.lsp.buf.code_action, "Code action")
	map("<leader>cr", vim.lsp.buf.rename, "Rename symbol")
	map("<leader>cd", vim.diagnostic.open_float, "Line diagnostics")
	map("[d", vim.diagnostic.goto_prev, "Previous diagnostic")
	map("]d", vim.diagnostic.goto_next, "Next diagnostic")
end

return M
