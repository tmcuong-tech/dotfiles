return {
	-- Shows Git changes in the sign column and supports hunk actions and blame.
	-- lewis6991/gitsigns.nvim
	{
		"lewis6991/gitsigns.nvim",
		event = { "BufReadPre", "BufNewFile" },
		opts = {
			signs = {
				add = { text = "▎" },
				change = { text = "▎" },
				delete = { text = "" },
				topdelete = { text = "" },
				changedelete = { text = "▎" },
				untracked = { text = "▎" },
			},
			current_line_blame = false, -- Toggleable via <leader>gtb
			current_line_blame_opts = {
				virt_text = true,
				virt_text_pos = "eol",
				delay = 300,
			},
			on_attach = function(buffer)
				local gs = package.loaded.gitsigns
				local function map(mode, l, r, desc)
					vim.keymap.set(mode, l, r, { buffer = buffer, desc = desc })
				end

				-- Navigation between hunks
				map("n", "]h", function()
					if vim.wo.diff then
						vim.cmd.normal({ "]c", bang = true })
					else
						gs.nav_hunk("next")
					end
				end, "Next Git Hunk")

				map("n", "[h", function()
					if vim.wo.diff then
						vim.cmd.normal({ "[c", bang = true })
					else
						gs.nav_hunk("prev")
					end
				end, "Previous Git Hunk")

				-- Hunk Actions
				map("n", "<leader>ghs", gs.stage_hunk, "Stage Hunk")
				map("n", "<leader>ghr", gs.reset_hunk, "Reset Hunk")
				map("v", "<leader>ghs", function()
					gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
				end, "Stage Selected Hunk")
				map("v", "<leader>ghr", function()
					gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
				end, "Reset Selected Hunk")
				map("n", "<leader>ghS", gs.stage_buffer, "Stage Entire Buffer")
				map("n", "<leader>ghu", gs.undo_stage_hunk, "Undo Stage Hunk")
				map("n", "<leader>ghR", gs.reset_buffer, "Reset Entire Buffer")
				map("n", "<leader>ghp", gs.preview_hunk_inline, "Preview Hunk Inline")
				map("n", "<leader>ghb", function()
					gs.blame_line({ full = true })
				end, "Blame Line (Full)")
				map("n", "<leader>ghd", gs.diffthis, "Diff This File")
				map("n", "<leader>gtb", gs.toggle_current_line_blame, "Toggle Inline Blame")
			end,
		},
	},

	-- Opens the Lazygit terminal interface from Neovim (requires the lazygit CLI).
	-- kdheepak/lazygit.nvim
	{
		"kdheepak/lazygit.nvim",
		cmd = {
			"LazyGit",
			"LazyGitConfig",
			"LazyGitCurrentFile",
			"LazyGitFilter",
			"LazyGitFilterCurrentFile",
		},
		dependencies = {
			-- Shared Lua utilities used by the plugin.
			-- nvim-lua/plenary.nvim
			"nvim-lua/plenary.nvim",
		},
		keys = {
			{ "<leader>gg", "<cmd>LazyGit<cr>", desc = "Open LazyGit" },
			{ "<leader>gf", "<cmd>LazyGitCurrentFile<cr>", desc = "LazyGit Current File History" },
		},
	},

	-- Displays file history and side-by-side diffs, including merge-conflict views.
	-- sindrets/diffview.nvim
	{
		"sindrets/diffview.nvim",
		cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewToggleFiles", "DiffviewFileHistory" },
		dependencies = {
			-- Shared Lua utilities required by Diffview.
			-- nvim-lua/plenary.nvim
			"nvim-lua/plenary.nvim",
		},
		keys = {
			{ "<leader>gd", "<cmd>DiffviewOpen<cr>", desc = "Open Git Diffview" },
			{ "<leader>gD", "<cmd>DiffviewClose<cr>", desc = "Close Git Diffview" },
			{ "<leader>gC", "<cmd>DiffviewFileHistory %<cr>", desc = "Current File Git History" },
			{ "<leader>gH", "<cmd>DiffviewFileHistory<cr>", desc = "Project Git History" },
		},
		opts = {
			enhanced_diff_hl = true,
			view = {
				merge_tool = {
					layout = "diff3_mixed", -- Ideal layout for resolving merge conflicts
				},
			},
		},
	},

	-- Highlights merge-conflict regions and provides actions to choose conflict sides.
	-- akinsho/git-conflict.nvim
	{
		"akinsho/git-conflict.nvim",
		version = "*",
		event = "BufReadPre",
		opts = {
			default_mappings = true,
			disable_diagnostics = true, -- Prevent LSP errors inside conflict blocks
		},
	},

	-- Creates repository web links for the current file, line, or selection.
	-- linrongbin16/gitlinker.nvim
	{
		"linrongbin16/gitlinker.nvim",
		cmd = "GitLink",
		opts = {},
		keys = {
			{ "<leader>gy", "<cmd>GitLink<cr>", mode = { "n", "v" }, desc = "Copy Git Permalink to Clipboard" },
			{ "<leader>gY", "<cmd>GitLink!<cr>", mode = { "n", "v" }, desc = "Open Git Link in Browser" },
		},
	},
}
