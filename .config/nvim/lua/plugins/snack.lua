return {
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
      bigfile = { enabled = true },

      -- Alpha is the dashboard used by this configuration.
      dashboard = { enabled = false },

      explorer = {
        enabled = true,
        replace_netrw = true,
      },

      indent = { enabled = true },

      -- Dressing.nvim provides vim.ui.input in this config.
      input = { enabled = false },

      notifier = {
        enabled = true,
        timeout = 3000,
      },

      -- Telescope is the default picker; Snacks.picker remains available to
      -- integrations such as Yanky.
      picker = {
        enabled = true,
        hidden = true,
        ignored = true,
      },

      quickfile = { enabled = true },
      scope = { enabled = true },

      -- mini.animate handles scrolling in this configuration.
      scroll = { enabled = false },

      statuscolumn = { enabled = true },
      words = { enabled = true },
    },
  },
}
