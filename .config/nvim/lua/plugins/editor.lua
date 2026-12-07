return {

	-- Fuzzy Finder (Snacks Picker - LazyVim default)
	{
		"folke/snacks.nvim",
		opts = {
			picker = {
				hidden = true,
				ignored = false,
				sources = {
					files = { hidden = true },
					grep = { hidden = true },
				},
			},
		},
		keys = {
			{
				"<leader><space>",
				function()
					Snacks.picker.files()
				end,
				desc = "Find Files",
			},
			{
				"<leader>/",
				function()
					Snacks.picker.grep()
				end,
				desc = "Grep (Search Text)",
			},
			{
				"<leader>fb",
				function()
					Snacks.picker.buffers()
				end,
				desc = "Buffers",
			},
			{
				"<leader>fr",
				function()
					Snacks.picker.recent()
				end,
				desc = "Recent Files",
			},
		},
	},

	-- Fast Navigation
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
				desc = "Flash",
			},
			{
				"S",
				mode = { "n", "o", "x" },
				function()
					require("flash").treesitter()
				end,
				desc = "Flash Treesitter",
			},
		},
	},

	-- Git Signs
	{
		"lewis6991/gitsigns.nvim",
		event = "LazyFile",
		opts = {
			signs = {
				add = { text = "▎" },
				change = { text = "▎" },
				delete = { text = "" },
				topdelete = { text = "" },
				changedelete = { text = "▎" },
				untracked = { text = "▎" },
			},
			on_attach = function(buffer)
				local gs = package.loaded.gitsigns
				local function map(mode, l, r, desc)
					vim.keymap.set(mode, l, r, { buffer = buffer, desc = desc })
				end

				map("n", "]h", function()
					if vim.wo.diff then
						vim.cmd.normal({ "]c", bang = true })
					else
						gs.nav_hunk("next")
					end
				end, "Next Hunk")
				map("n", "[h", function()
					if vim.wo.diff then
						vim.cmd.normal({ "[c", bang = true })
					else
						gs.nav_hunk("prev")
					end
				end, "Prev Hunk")
				map("n", "<leader>ghp", gs.preview_hunk_inline, "Preview Hunk Inline")
				map("n", "<leader>ghr", gs.reset_hunk, "Reset Hunk")
				map("n", "<leader>ghb", function()
					gs.blame_line({ full = true })
				end, "Blame Line")
			end,
		},
	},

	-- Which-Key
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {
			preset = "helix",
			spec = {
				{ "<leader>b", group = "buffer" },
				{ "<leader>c", group = "code" },
				{ "<leader>f", group = "file/find" },
				{ "<leader>g", group = "git" },
				{ "<leader>q", group = "quit/session" },
				{ "<leader>u", group = "ui" },
				{ "<leader>w", group = "windows" },
				{ "<leader><tab>", group = "tabs" },
			},
		},
	},

	-- Todo Comments
	{
		"folke/todo-comments.nvim",
		cmd = { "TodoTrouble" },
		event = "LazyFile",
		opts = {},
		keys = {
			{
				"]t",
				function()
					require("todo-comments").jump_next()
				end,
				desc = "Next Todo Comment",
			},
			{
				"[t",
				function()
					require("todo-comments").jump_prev()
				end,
				desc = "Previous Todo Comment",
			},
			{
				"<leader>ft",
				function()
					Snacks.picker.todo_comments()
				end,
				desc = "Find Todos",
			},
		},
	},

	-- Diagnostics List
	{
		"folke/trouble.nvim",
		cmd = { "Trouble" },
		opts = {},
		keys = {
			{ "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnostics (Trouble)" },
			{ "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Buffer Diagnostics (Trouble)" },
		},
	},

	-- Render Markdown
	{
		"MeanderingProgrammer/render-markdown.nvim",
		ft = { "markdown" }, -- 'codecompanion', 'Avante', 'quarto'...
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
			"nvim-mini/mini.nvim", -- or  'nvim-tree/nvim-web-devicons' if you use devicons
		},
		keys = {
			{ "<leader>mr", "<cmd>RenderMarkdown toggle<cr>", desc = "Markdown: toggle render" },
			{ "<leader>mb", "<cmd>RenderMarkdown buf_toggle<cr>", desc = "Markdown: toggle render (buffer)" },
			{ "<leader>me", "<cmd>RenderMarkdown expand<cr>", desc = "Markdown: increase anti-conceal" },
			{ "<leader>mc", "<cmd>RenderMarkdown contract<cr>", desc = "Markdown: decrease anti-conceal" },
		},

		---@module 'render-markdown'
		---@type render.md.UserConfig
		opts = {
			enabled = true,
			file_types = { "markdown" },
			render_modes = { "n", "c", "t" }, -- add 'i' to also render while typing
			max_file_size = 10.0, -- MB
			debounce = 100, -- ms

			-- Show raw text on the cursor line to make editing easier
			anti_conceal = {
				enabled = true,
				above = 0,
				below = 0,
			},

			heading = {
				enabled = true,
				sign = true,
				position = "overlay",
				icons = { "󰲡 ", "󰲣 ", "󰲥 ", "󰲧 ", "󰲩 ", "󰲫 " },
				signs = { "󰫎 " },
				width = "full", -- 'block' to make the background wrap only the text
				left_margin = 0,
				left_pad = 0,
				right_pad = 0,
				min_width = 0,
				border = false,
				above = "▄",
				below = "▀",
				backgrounds = {
					"RenderMarkdownH1Bg",
					"RenderMarkdownH2Bg",
					"RenderMarkdownH3Bg",
					"RenderMarkdownH4Bg",
					"RenderMarkdownH5Bg",
					"RenderMarkdownH6Bg",
				},
				foregrounds = {
					"RenderMarkdownH1",
					"RenderMarkdownH2",
					"RenderMarkdownH3",
					"RenderMarkdownH4",
					"RenderMarkdownH5",
					"RenderMarkdownH6",
				},
			},

			paragraph = {
				enabled = true,
				left_margin = 0,
				min_width = 0,
			},

			code = {
				enabled = true,
				sign = true,
				style = "full", -- 'full' | 'normal' | 'language' | 'none'
				position = "left",
				language_icon = true,
				language_name = true,
				language_pad = 0,
				disable_background = { "diff" },
				width = "full", -- 'block' to fit the content
				left_margin = 0,
				left_pad = 1,
				right_pad = 1,
				min_width = 0,
				border = "hide", -- 'thin' | 'thick' | 'hide' | 'none'
				above = "▄",
				below = "▀",
				inline_left = "",
				inline_right = "",
				inline_pad = 0,
				highlight = "RenderMarkdownCode",
				highlight_inline = "RenderMarkdownCodeInline",
			},

			dash = {
				enabled = true,
				icon = "─",
				width = "full",
				highlight = "RenderMarkdownDash",
			},

			bullet = {
				enabled = true,
				icons = { "●", "○", "◆", "◇" },
				ordered_icons = {},
				left_pad = 0,
				right_pad = 1,
				highlight = "RenderMarkdownBullet",
			},

			checkbox = {
				enabled = true,
				position = "inline",
				unchecked = { icon = "󰄱 ", highlight = "RenderMarkdownUnchecked" },
				checked = { icon = "󰱒 ", highlight = "RenderMarkdownChecked" },
				custom = {
					todo = { raw = "[-]", rendered = "󰥔 ", highlight = "RenderMarkdownTodo" },
				},
			},

			quote = {
				enabled = true,
				icon = "▋",
				repeat_linebreak = false,
				highlight = "RenderMarkdownQuote",
			},

			pipe_table = {
				enabled = true,
				preset = "none", -- 'round' | 'double' | 'heavy'
				style = "full",
				cell = "padded", -- 'overlay' | 'raw' | 'padded'
				padding = 1,
				min_width = 0,
				alignment_indicator = "━",
				head = "RenderMarkdownTableHead",
				row = "RenderMarkdownTableRow",
				filler = "RenderMarkdownTableFill",
			},

			-- GitHub & Obsidian style callouts are built in, add custom ones here
			callout = {
				note = { raw = "[!NOTE]", rendered = "󰋽 Note", highlight = "RenderMarkdownInfo" },
				tip = { raw = "[!TIP]", rendered = "󰌶 Tip", highlight = "RenderMarkdownSuccess" },
				important = { raw = "[!IMPORTANT]", rendered = "󰅾 Important", highlight = "RenderMarkdownHint" },
				warning = { raw = "[!WARNING]", rendered = "󰀪 Warning", highlight = "RenderMarkdownWarn" },
				caution = { raw = "[!CAUTION]", rendered = "󰳦 Caution", highlight = "RenderMarkdownError" },
				-- custom callout example:
				-- mynote = { raw = '[!MYNOTE]', rendered = '󰎚 My note', highlight = 'RenderMarkdownInfo' },
			},

			link = {
				enabled = true,
				footnote = { enabled = true, superscript = true, prefix = "", suffix = "" },
				image = "󰥶 ",
				email = "󰀓 ",
				hyperlink = "󰌹 ",
				highlight = "RenderMarkdownLink",
				wiki = { icon = "󱗖 ", highlight = "RenderMarkdownWikiLink" },
				custom = {
					web = { pattern = "^http", icon = "󰖟 " },
					github = { pattern = "github%.com", icon = "󰊤 " },
					youtube = { pattern = "youtube%.com", icon = "󰗃 " },
				},
			},

			sign = {
				enabled = true,
				highlight = "RenderMarkdownSign",
			},

			-- Indent content according to heading level (disabled by default)
			indent = {
				enabled = false,
				per_level = 2,
				skip_level = 1,
				skip_heading = false,
			},

			-- LaTeX: requires `pylatexenc` (latex2text). If it's not installed, disable this to avoid warnings
			latex = {
				enabled = true,
				highlight = "RenderMarkdownMath",
				position = "above",
				top_pad = 0,
				bottom_pad = 0,
			},

			html = {
				enabled = true,
				comment = { conceal = true },
			},

			win_options = {
				conceallevel = { default = vim.o.conceallevel, rendered = 3 },
				concealcursor = { default = vim.o.concealcursor, rendered = "" },
			},

			-- Per-buffer-type overrides
			overrides = {
				buftype = {
					nofile = {
						render_modes = true,
						padding = { highlight = "NormalFloat" },
						sign = { enabled = false },
					},
				},
			},

			-- Autocompletion for checkboxes and callouts
			completions = {
				blink = { enabled = false }, -- enable if you use blink.cmp
				lsp = { enabled = false },
			},
		},
	},
}
