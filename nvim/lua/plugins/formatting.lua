return {
  -- download formatter from mason
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        "clang-format",
        "ruff",
        "shfmt",
        "google-java-format",
        "prettier",
        "markdownlint-cli2",
        "markdown-toc",
      },
    },
  },

  -- formatter for each language
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        -- c / cpp
        c = { "clang_format" },
        cpp = { "clang_format" },

        -- python
        python = { "ruff_organize_imports", "ruff_format" },

        -- rust
        rust = { "rustfmt" },
        java = { "google-java-format" },

        -- bash
        sh = { "shfmt" },
        bash = { "shfmt" },
      },
      formatters = {
        shfmt = {
          -- tab = 2
          prepend_args = { "-i", "2", "-ci" },
        },
        ["google-java-format"] = {
          prepend_args = { "--aosp" },
        },
      },
    },
  },
}
