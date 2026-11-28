-- Configure the Snacks animation library and smooth scrolling.
-- This uses only Neovim Lua APIs, so the same settings work on Windows and Linux.
return {
  "folke/snacks.nvim",
  opts = {
    animate = {
      enabled = true,
      fps = 120,
    },
    scroll = {
      enabled = true,
      animate = {
        duration = { step = 10, total = 200 },
        easing = "linear",
      },
      animate_repeat = {
        delay = 100,
        duration = { step = 5, total = 50 },
        easing = "linear",
      },
    },
    indent = {
      enabled = true,
      animate = {
        enabled = true,
        style = "out",
        easing = "linear",
        duration = { step = 20, total = 300 },
      },
    },
  },
}
