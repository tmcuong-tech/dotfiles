-- Provides NASM/GAS/Go Assembly language features through asm-lsp.
-- bergercookie/asm-lsp
-- Launch and filetype defaults come from neovim/nvim-lspconfig.
local executable = vim.fn.exepath("asm-lsp")
if executable == "" then
	executable = vim.fn.expand("~/.local/bin/asm-lsp")
end

return {
	cmd = { executable },
	filetypes = { "asm", "vmasm" },
	root_markers = { ".asm-lsp.toml", ".git" },
}
