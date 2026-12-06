return {
	-- Core Debug Adapter Protocol client for starting and controlling debug sessions.
	-- mfussenegger/nvim-dap
	{
		"mfussenegger/nvim-dap",
		dependencies = {
			-- Provides debugger panes for variables, stacks, scopes, and the REPL.
			-- rcarriga/nvim-dap-ui (with its async IO dependency) is configured
			-- here only; keeping it in one spec avoids loading it twice.
			{
				"rcarriga/nvim-dap-ui",
				dependencies = {
					-- nvim-neotest/nvim-nio
					"nvim-neotest/nvim-nio",
				},
				opts = {},
			},
			-- Displays variable values and stop reasons inline during debugging.
			-- theHamsta/nvim-dap-virtual-text
			{ "theHamsta/nvim-dap-virtual-text", opts = { commented = true, show_stop_reason = true } },
		},
		keys = {
			{
				"<leader>db",
				function()
					require("dap").toggle_breakpoint()
				end,
				desc = "Toggle breakpoint",
			},
			{
				"<leader>dB",
				function()
					require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: "))
				end,
				desc = "Conditional breakpoint",
			},
			{
				"<leader>dc",
				function()
					require("dap").continue()
				end,
				desc = "Start / continue",
			},
			{
				"<leader>dC",
				function()
					require("dap").run_to_cursor()
				end,
				desc = "Run to cursor",
			},
			{
				"<leader>di",
				function()
					require("dap").step_into()
				end,
				desc = "Step into",
			},
			{
				"<leader>do",
				function()
					require("dap").step_over()
				end,
				desc = "Step over",
			},
			{
				"<leader>dO",
				function()
					require("dap").step_out()
				end,
				desc = "Step out",
			},
			{
				"<leader>dp",
				function()
					require("dap").pause()
				end,
				desc = "Pause",
			},
			{
				"<leader>dr",
				function()
					require("dap").repl.toggle()
				end,
				desc = "Toggle REPL",
			},
			{
				"<leader>dl",
				function()
					require("dap").run_last()
				end,
				desc = "Run last session",
			},
			{
				"<leader>dt",
				function()
					require("dap").terminate()
				end,
				desc = "Terminate session",
			},
			{
				"<leader>dw",
				function()
					require("dap.ui.widgets").hover()
				end,
				desc = "Hover variable",
			},
			{
				"<leader>du",
				function()
					require("dapui").toggle()
				end,
				desc = "Toggle debug UI",
			},
			{
				"<leader>de",
				function()
					require("dapui").eval()
				end,
				mode = { "n", "v" },
				desc = "Evaluate expression",
			},
		},
		config = function()
			require("config.dap").setup()
		end,
	},
	-- Installs and configures debug adapters through Mason.
	-- jay-babu/mason-nvim-dap.nvim
	{
		"jay-babu/mason-nvim-dap.nvim",
		dependencies = {
			-- Core DAP client used by the Mason adapter integration.
			-- mfussenegger/nvim-dap
			"mfussenegger/nvim-dap",
			-- Installs external tools and debugger adapters.
			-- mason-org/mason.nvim
			"mason-org/mason.nvim",
		},
		opts = {
			ensure_installed = { "codelldb", "python", "bash" },
			handlers = {},
		},
	},
}
