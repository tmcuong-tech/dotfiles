local M = {}

function M.setup()
	local servers = require("config.lsp.servers")
	local capabilities = require("blink.cmp").get_lsp_capabilities()

	vim.lsp.config("*", { capabilities = capabilities })
	for _, server in ipairs(servers) do
		vim.lsp.config(server, require("config.lsp.servers." .. server))
	end

	require("mason").setup()
	-- asm-lsp is installed from its upstream release binary because its
	-- current Cargo package cannot build against the system OpenSSL version.
	local mason_servers = vim.tbl_filter(function(server)
		return server ~= "asm_lsp"
	end, servers)
	require("mason-lspconfig").setup({ ensure_installed = mason_servers })
	vim.lsp.enable(servers)
	vim.api.nvim_create_autocmd("LspAttach", {
		group = vim.api.nvim_create_augroup("user_lsp_attach", { clear = true }),
		callback = require("config.lsp.keymaps").on_attach,
	})
end

return M
