-- Provides NASM/GAS/Go Assembly language features through asm-lsp.
-- bergercookie/asm-lsp
-- Launch and filetype defaults come from neovim/nvim-lspconfig.
local executable = vim.env.ASM_LSP
if not executable or executable == "" then
	executable = vim.fn.exepath("asm-lsp")
	if executable == "" then
		executable = "asm-lsp"
	end
end

return {
	-- Set ASM_LSP to a full executable path when asm-lsp is not on PATH.
	cmd = { executable },
	filetypes = { "asm", "vmasm" },
	root_markers = { ".asm-lsp.toml", ".git" },
}
