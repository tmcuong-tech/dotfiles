local M = {}

function M.setup()
	local servers = require("config.lsp.servers")
	local capabilities = require("blink.cmp").get_lsp_capabilities()

	vim.lsp.config("*", { capabilities = capabilities })
	for _, server in ipairs(servers) do
		vim.lsp.config(server, require("config.lsp.servers." .. server))
	end

	-- Servers with custom cmd that may be installed outside Mason are only
	-- enabled when their executable exists, so missing optional tools do not
	-- produce errors when opening matching filetypes.
	local optional_cmd_servers = { asm_lsp = true, postgres_lsp = true }
	local mason_servers = vim.tbl_filter(function(server)
		return not optional_cmd_servers[server]
	end, servers)
	require("mason-lspconfig").setup({
		ensure_installed = mason_servers,
		automatic_enable = false,
	})

	local enabled = {}
	for _, server in ipairs(servers) do
		if optional_cmd_servers[server] then
			local cfg = require("config.lsp.servers." .. server)
			local cmd = cfg.cmd
			if type(cmd) == "table" and type(cmd[1]) == "string" and vim.fn.executable(cmd[1]) == 1 then
				enabled[#enabled + 1] = server
			end
		else
			enabled[#enabled + 1] = server
		end
	end
	vim.lsp.enable(enabled)
	vim.api.nvim_create_autocmd("LspAttach", {
		group = vim.api.nvim_create_augroup("user_lsp_attach", { clear = true }),
		callback = require("config.lsp.keymaps").on_attach,
	})
end

return M
