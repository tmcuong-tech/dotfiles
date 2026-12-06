return {
	-- Searches files, text, buffers, help tags, and recent files with fuzzy matching.
	-- nvim-telescope/telescope.nvim
	{
		"nvim-telescope/telescope.nvim",
		cmd = "Telescope",
		version = false,
		dependencies = {
			-- Shared Lua utilities required by Telescope.
			-- nvim-lua/plenary.nvim
			"nvim-lua/plenary.nvim",
			-- Adds a native FZF sorter for faster Telescope results.
			-- nvim-telescope/telescope-fzf-native.nvim
			{
				"nvim-telescope/telescope-fzf-native.nvim",
				build = "make",
				enabled = vim.fn.executable("make") == 1,
			},
		},
		keys = {
			{
				"<leader>ff",
				function()
					require("telescope.builtin").find_files({ cwd = require("config.util").root() })
				end,
				desc = "Find Files (root dir)",
			},
			{
				"<leader>fF",
				function()
					require("telescope.builtin").find_files()
				end,
				desc = "Find Files (cwd)",
			},
			{ "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Live Grep (Search Text)" },
			{ "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "List Open Buffers" },
			{ "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Search Help Tags" },
			{ "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "Recent Files" },
		},
		opts = function()
			local actions = require("telescope.actions")
			return {
				defaults = {
					prompt_prefix = "  ",
					selection_caret = " ",
					path_display = { "truncate" },
					mappings = {
						i = {
							["<C-j>"] = actions.move_selection_next,
							["<C-k>"] = actions.move_selection_previous,
							["<Esc>"] = actions.close,
						},
					},
				},
				pickers = {
					find_files = { hidden = true },
				},
			}
		end,
		config = function(_, opts)
			local telescope = require("telescope")
			telescope.setup(opts)
			pcall(telescope.load_extension, "fzf")
		end,
	},

	-- Provides LazyVim's default Snacks file explorer.
	-- folke/snacks.nvim
	{
		"folke/snacks.nvim",
		-- Load eagerly so `replace_netrw` can open the explorer for
		-- `nvim <directory>` before any key is pressed.
		priority = 1000,
		lazy = false,
		opts = {
			explorer = {},
			picker = {
				sources = {
					explorer = {
						hidden = true,
					},
				},
			},
		},
		keys = {
			{
				"<leader>e",
				function()
					local cwd = (vim.uv or vim.loop).cwd()
					local explorer = Snacks.picker.get({ source = "explorer" })[1]
					if explorer and not explorer.closed then
						if explorer:is_focused() then
							explorer:close()
						else
							if explorer:cwd() ~= cwd then
								explorer:set_cwd(cwd)
							end
							explorer:focus()
						end
					else
						Snacks.explorer({ cwd = cwd })
					end
				end,
				desc = "Explorer (cwd)",
			},
			{
				"<leader>E",
				function()
					local root = require("config.util").root()
					local explorer = Snacks.picker.get({ source = "explorer" })[1]
					if explorer and not explorer.closed then
						if explorer:is_focused() and explorer:cwd() == root then
							explorer:close()
						else
							if explorer:cwd() ~= root then
								explorer:set_cwd(root)
							end
							explorer:focus()
						end
					else
						Snacks.explorer({ cwd = root })
					end
				end,
				desc = "Explorer (root dir)",
			},
			{ "<leader>fe", "<leader>E", desc = "Explorer (root dir)", remap = true },
			{ "<leader>fE", "<leader>e", desc = "Explorer (cwd)", remap = true },
		},
	},

	-- Jumps to visible text and Treesitter nodes using short search labels.
	-- folke/flash.nvim
	{
		"folke/flash.nvim",
		event = "VeryLazy",
		opts = {},
		keys = {
			{
				"s",
				mode = { "n", "x", "o" },
				function()
					require("flash").jump()
				end,
				desc = "Flash Jump",
			},
			{
				"S",
				mode = { "n", "x", "o" },
				function()
					require("flash").treesitter()
				end,
				desc = "Flash Treesitter",
			},
		},
	},

	-- Shows available keybindings in a popup as key sequences are entered.
	-- folke/which-key.nvim
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {
			preset = "modern",
			spec = {
				{ "<leader>b", group = "Buffers" },
				{ "<leader>c", group = "Code" },
				{ "<leader>d", group = "Debug" },
				{ "<leader>f", group = "Find" },
				{ "<leader>g", group = "Git" },
				{ "<leader>s", group = "Search" },
				{ "<leader>t", group = "Terminal" },
				{ "<leader>u", group = "UI" },
				{ "<leader>w", group = "Windows" },
				{ "<leader>x", group = "Diagnostics" },
			},
		},
	},

	-- Collects diagnostics and other trouble items in a navigable list.
	-- folke/trouble.nvim
	{
		"folke/trouble.nvim",
		cmd = { "Trouble" },
		opts = {},
		keys = {
			{ "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Workspace Diagnostics" },
			{ "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Buffer Diagnostics" },
		},
	},

	-- Searches and replaces text across project files.
	-- MagicDuck/grug-far.nvim
	{
		"MagicDuck/grug-far.nvim",
		cmd = "GrugFar",
		opts = { headerMaxWidth = 80 },
		keys = {
			{
				"<leader>sr",
				function()
					require("grug-far").open({ transient = true })
				end,
				mode = { "n", "v" },
				desc = "Search and Replace",
			},
		},
	},

	-- Opens and manages floating or split terminal windows.
	-- akinsho/toggleterm.nvim
	{
		"akinsho/toggleterm.nvim",
		version = "*",
		lazy = false,
		keys = {
			{ "<leader>th", "<cmd>ToggleTerm direction=horizontal<cr>", desc = "Toggle Horizontal Terminal" },
		},
		opts = {
			-- Creates <C-\> in both normal and insert mode from one place.
			open_mapping = [[<C-\>]],
			direction = "float",
			float_opts = { border = "rounded" },
		},
	},
}
