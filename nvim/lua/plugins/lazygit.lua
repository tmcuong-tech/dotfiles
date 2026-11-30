return {
  "kdheepak/lazygit.nvim",
  lazy = true,
  cmd = {
    "LazyGit",
    "LazyGitConfig",
    "LazyGitCurrentFile",
    "LazyGitFilter",
    "LazyGitFilterCurrentFile",
  },
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-telescope/telescope.nvim", -- Tùy chọn: dùng để tìm kiếm nhiều Git repo
  },
  keys = {
    { "<leader>lg", "<cmd>LazyGit<cr>", desc = "Mở LazyGit" },
    { "<leader>lc", "<cmd>LazyGitCurrentFile<cr>", desc = "LazyGit cho file hiện tại" },
    { "<leader>lf", "<cmd>LazyGitFilter<cr>", desc = "Lịch sử commit toàn bộ repo" },
    { "<leader>lb", "<cmd>LazyGitFilterCurrentFile<cr>", desc = "Lịch sử commit của file hiện tại" },
    { "<leader>lr", "<cmd>Telescope lazygit<cr>", desc = "Tìm kiếm các Git repo" },
  },
  init = function()
    -- Giao diện cửa sổ nổi (Floating Window)
    vim.g.lazygit_floating_window_winblend = 0 -- Độ trong suốt (0 là rõ nét nhất)
    vim.g.lazygit_floating_window_scaling_factor = 0.9 -- Kích thước chiếm 90% màn hình
    vim.g.lazygit_floating_window_border_chars = { "╭", "─", "╮", "│", "╯", "─", "╰", "│" } -- Bo góc mềm mại
    vim.g.lazygit_floating_window_use_plenary = 0 -- Dùng API mặc định của Neovim (ổn định hơn)

    -- Tích hợp nâng cao
    vim.g.lazygit_use_neovim_remote = 1 -- Mở file từ Lazygit thẳng vào Neovim hiện tại (cần cài neovim-remote)
    vim.g.lazygit_use_custom_config_file_path = 0 -- Đổi thành 1 nếu muốn tự chỉ định đường dẫn config
    vim.g.lazygit_config_file_path = {} -- Đường dẫn tới file config.yml của lazygit (nếu bật tùy chọn trên)
  end,
  config = function()
    -- Tích hợp extension vào Telescope để quản lý nhiều dự án cùng lúc
    pcall(function()
      require("telescope").load_extension("lazygit")
    end)
  end,
}
