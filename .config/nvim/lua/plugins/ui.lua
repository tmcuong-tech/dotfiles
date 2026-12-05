return {
	-- Supplies filetype and file icons for plugins that display file entries.
	-- nvim-tree/nvim-web-devicons
	{
		"nvim-tree/nvim-web-devicons",
		lazy = true,
	},
	-- Displays a customizable statusline with mode, diagnostics, Git, and file data.
	-- nvim-lualine/lualine.nvim
	{
		"nvim-lualine/lualine.nvim",
		event = "VeryLazy",
		dependencies = {
			-- Supplies icons used by statusline components.
			-- nvim-tree/nvim-web-devicons
			"nvim-tree/nvim-web-devicons",
		},
		opts = require("config.lualine"),
	},
	-- Shows open buffers as an interactive tabline with navigation and pinning.
	-- akinsho/bufferline.nvim
	{
		"akinsho/bufferline.nvim",
		version = "*",
		event = "VeryLazy",
		dependencies = {
			-- Supplies file icons in buffer entries.
			-- nvim-tree/nvim-web-devicons
			"nvim-tree/nvim-web-devicons",
		},
		keys = {
			{ "<S-h>", "<cmd>BufferLineCyclePrev<cr>", desc = "Previous buffer" },
			{ "<S-l>", "<cmd>BufferLineCycleNext<cr>", desc = "Next buffer" },
			{ "<leader>bp", "<cmd>BufferLineTogglePin<cr>", desc = "Toggle pin" },
			{ "<leader>bd", "<cmd>bdelete<cr>", desc = "Close buffer" },
			{ "<leader>bo", "<cmd>BufferLineCloseOthers<cr>", desc = "Close other buffers" },
		},
		opts = {
			options = {
				mode = "buffers",
				diagnostics = "nvim_lsp",
				always_show_bufferline = false,
				offsets = {
					{ filetype = "neo-tree", text = "File Explorer", highlight = "Directory", text_align = "left" },
				},
			},
		},
	},
	-- Enhances messages, command-line UI, search, and LSP progress displays.
	-- folke/noice.nvim
	{
		"folke/noice.nvim",
		event = "VeryLazy",
		dependencies = {
			-- Provides reusable UI components for Noice.
			-- MunifTanjim/nui.nvim
			"MunifTanjim/nui.nvim",
			-- Displays notifications routed through Noice.
			-- rcarriga/nvim-notify
			{ "rcarriga/nvim-notify", opts = {} },
		},
		opts = {
			presets = {
				bottom_search = true,
				command_palette = true,
				long_message_to_split = true,
				lsp_doc_border = true,
			},
		},
		keys = {
			{ "<leader>sn", "<cmd>Noice history<cr>", desc = "Notification history" },
			{ "<leader>sd", "<cmd>Noice dismiss<cr>", desc = "Dismiss notifications" },
		},
	},
	-- Shows indentation guides and the current code scope in buffers.
	-- lukas-reineke/indent-blankline.nvim
	{
		"lukas-reineke/indent-blankline.nvim",
		main = "ibl",
		event = { "BufReadPost", "BufNewFile" },
		opts = {
			indent = { char = "│" },
			scope = { enabled = true, show_start = false, show_end = false },
		},
	},
	-- Provides a customizable startup dashboard with shortcuts.
	-- goolord/alpha-nvim
	{
		"goolord/alpha-nvim",
		event = "VimEnter",
		dependencies = {
			-- Supplies icons used by the dashboard buttons.
			-- nvim-tree/nvim-web-devicons
			"nvim-tree/nvim-web-devicons",
		},
		config = function()
			local alpha = require("alpha")
			local dashboard = require("alpha.themes.dashboard")
			dashboard.section.header.val = {
				"	██╗      █████╗ ███████╗██╗   ██╗██╗   ██╗██╗███╗   ███╗          Z	",
				"	██║     ██╔══██╗╚══███╔╝╚██╗ ██╔╝██║   ██║██║████╗ ████║      Z    	",
				"	██║     ███████║  ███╔╝  ╚████╔╝ ██║   ██║██║██╔████╔██║   z       	",
				"	██║     ██╔══██║ ███╔╝    ╚██╔╝  ╚██╗ ██╔╝██║██║╚██╔╝██║ z         	",
				"	███████╗██║  ██║███████╗   ██║    ╚████╔╝ ██║██║ ╚═╝ ██║           	",
				"	╚══════╝╚═╝  ╚═╝╚══════╝   ╚═╝     ╚═══╝  ╚═╝╚═╝     ╚═╝           	",
			}
			dashboard.section.buttons.val = {
        		dashboard.button("f", " " .. " Find file",       "<cmd> lua LazyVim.pick()() <cr>"),
        		dashboard.button("n", " " .. " New file",        [[<cmd> ene <BAR> startinsert <cr>]]),
        		dashboard.button("r", " " .. " Recent files",    [[<cmd> lua LazyVim.pick("oldfiles")() <cr>]]),
        		dashboard.button("g", " " .. " Find text",       [[<cmd> lua LazyVim.pick("live_grep")() <cr>]]),
        		dashboard.button("c", " " .. " Config",          "<cmd> lua LazyVim.pick.config_files()() <cr>"),
        		dashboard.button("s", " " .. " Restore Session", [[<cmd> lua require("persistence").load() <cr>]]),
        		dashboard.button("x", " " .. " Lazy Extras",     "<cmd> LazyExtras <cr>"),
        		dashboard.button("l", "󰒲 " .. " Lazy",            "<cmd> Lazy <cr>"),
        		dashboard.button("q", " " .. " Quit",            "<cmd> qa <cr>"),
      		}
			dashboard.opts.layout = {
				{
					type = "group",
					val = {
						{ type = "padding", val = 2 },
						dashboard.section.header,
						{ type = "padding", val = 2 },
						dashboard.section.buttons,
						dashboard.section.footer,
					},
					opts = { position = "v_center" },
				},
			}
			alpha.setup(dashboard.opts)
		end,
	},
}
