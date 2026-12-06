return {
	-- Animation for cursor
	{
		"sphamba/smear-cursor.nvim",
		event = "VeryLazy",
		cond = vim.g.neovide == nil,
		opts = {
			hide_target_hack = true,
			cursor_color = "none",
		},
		specs = {
			{
				"nvim-mini/mini.animate",
				optional = true,
				opts = {
					cursor = { enable = false },
				},
			},
		},
	},

	  -- Snacks UI (Smooth Scroll, Indent Guides & Notifier)
	{
    "folke/snacks.nvim",
    opts = {
      scroll = {
        enabled = true,
        animate = {
          duration = { step = 15, total = 250 },
          easing = "linear",
        },
        
        animate_repeat = {
          delay = 100,
          duration = { step = 5, total = 50 },
          easing = "linear",
        },
        filter = function(buf)
          return vim.g.snacks_scroll ~= false
            and vim.b[buf].snacks_scroll ~= false
            and vim.bo[buf].buftype ~= "terminal"
        end,
      },
      indent = {
        enabled = true,
        char = "│",
        scope = { enabled = true },
      },
      notifier = {
        enabled = true,
        timeout = 3000,
      },
      dashboard = {
        enabled = true,
      },
    },
  },

}