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
			{ "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find Files" },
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
		opts = {
			picker = {
				enabled = true,
				sources = {
					explorer = { hidden = true },
				},
			},
			explorer = {
				enabled = true,
				replace_netrw = true,
			},
		},
		keys = {
			{
				"<leader>e",
				function()
					Snacks.explorer({ cwd = require("config.util.root")() })
				end,
				desc = "Explorer (root dir)",
			},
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
				{ "<leader>f", group = "Find" },
				{ "<leader>g", group = "Git" },
				{ "<leader>c", group = "Code" },
				{ "<leader>d", group = "Debug" },
				{ "<leader>r", group = "Refactor" },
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
		keys = {
			{ "<C-\\>", "<cmd>ToggleTerm direction=float<cr>", desc = "Toggle Floating Terminal" },
			{ "<leader>th", "<cmd>ToggleTerm direction=horizontal<cr>", desc = "Toggle Horizontal Terminal" },
		},
		opts = {
			open_mapping = [[<C-\>]],
			direction = "float",
			float_opts = { border = "rounded" },
		},
	},
}
