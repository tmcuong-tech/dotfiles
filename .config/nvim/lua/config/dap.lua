local M = {}

function M.setup()
	local dap = require("dap")
	local dapui = require("dapui")

	dap.listeners.after.event_initialized["dapui_config"] = function()
		dapui.open()
	end
	dap.listeners.before.event_terminated["dapui_config"] = function()
		dapui.close()
	end
	dap.listeners.before.event_exited["dapui_config"] = function()
		dapui.close()
	end

	vim.api.nvim_set_hl(0, "DapStoppedLine", { default = true, link = "Visual" })
	local signs = {
		Stopped = { "▶", "DiagnosticWarn", "DapStoppedLine" },
		Breakpoint = { "●", "DiagnosticError" },
		BreakpointCondition = { "◆", "DiagnosticInfo" },
		BreakpointRejected = { "○", "DiagnosticError" },
		LogPoint = { "◆", "DiagnosticInfo" },
	}
	for name, sign in pairs(signs) do
		vim.fn.sign_define("Dap" .. name, {
			text = sign[1],
			texthl = sign[2],
			linehl = sign[3],
			numhl = sign[3],
		})
	end

end

return M
