# Neovim Configuration

A modular Neovim setup managed by [lazy.nvim](https://github.com/folke/lazy.nvim). It uses **Space** as the leader key and `\` as the local leader.


## Structure
```structure
 .
├──  init.lua
├──  lazy-lock.json
├──  lua
│   ├──  config
│   │   ├──  autocmds.lua
│   │   ├──  dap.lua
│   │   ├──  keymaps.lua
│   │   ├──  lazy.lua
│   │   ├──  lsp
│   │   │   ├──  init.lua
│   │   │   ├──  keymaps.lua
│   │   │   └──  servers
│   │   │       ├──  bashls.lua
│   │   │       ├──  clangd.lua
│   │   │       ├──  init.lua
│   │   │       ├──  jdtls.lua
│   │   │       ├──  jsonls.lua
│   │   │       ├──  lua_ls.lua
│   │   │       ├──  postgres_lsp.lua
│   │   │       ├──  pyright.lua
│   │   │       └──  rust_analyzer.lua
│   │   ├──  lualine.lua
│   │   ├──  options.lua
│   │   ├──  toggle.lua
│   │   └──  util
│   │       ├──  init.lua
│   │       └──  root.lua
│   └──  plugins
│       ├──  coding.lua
│       ├──  colorscheme.lua
│       ├──  debugging.lua
│       ├──  editor.lua
│       ├──  git.lua
│       ├──  lsp.lua
│       ├──  treesitter.lua
│       └──  ui.lua
├──  nvim.log
└── 󰂺 README.md
```

## Features

- Gruvbox dark theme with hard contrast.
- Completion from LSP, file paths, snippets, and the current buffer. `Down` moves through code suggestions; `Tab` or `Enter` accepts the selected item.
- Language servers, diagnostics, formatting, and linting for the languages listed below.
- Error underlines and cursor-triggered diagnostic details.
- Tree-sitter syntax parsing and indentation guides.
- Telescope search, Neo-tree file navigation, and a centered Alpha startup dashboard.
- Git signs and hunk actions, LazyGit, diff/history views, conflict helpers, and repository permalinks.
- DAP client with a debug UI and adapters requested for C/C++, Python, and Bash.
- Floating/split terminal, statusline, bufferline, notification and command-line UI, and project-wide search/replace.

## Supported Languages and Tools

### Language servers

The LSP setup enables these servers. Mason installs them except for Assembly, which uses the upstream release binary described below:

| Language | Server | Formatting | Linting |
| --- | --- | --- | --- |
| Assembly (NASM / GAS / Go) | `asm_lsp` | — | asm-lsp diagnostics |
| Lua | `lua_ls` | StyLua | — |
| C, C++ | `clangd` | clang-format | cpplint |
| Python | `pyright` | Ruff | Ruff |
| Rust | `rust_analyzer` | rustfmt | — |
| Java | `jdtls` | google-java-format | — |
| Bash / shell | `bashls` | shfmt | ShellCheck |
| JSON / JSONC | `jsonls` | Prettier | — |
| PostgreSQL / SQL | `postgres_lsp` | LSP formatter fallback | PostgreSQL Language Server diagnostics |

`nvim-lspconfig` supplies the server launch and project-root defaults. PostgreSQL uses the official [Postgres Language Server](https://github.com/supabase-community/postgres-language-server). Its project requires a `postgres-language-server.jsonc` root file; create one from the project root with:

```sh
postgres-language-server init
```

Assembly uses [asm-lsp](https://github.com/bergercookie/asm-lsp) for NASM, GAS, and Go assembly. Its upstream prebuilt binary must be available as `asm-lsp` on Neovim's `PATH`; this setup excludes it from Mason's Cargo-based install because that build currently fails with OpenSSL 4. It detects `.asm-lsp.toml` or `.git` as a project root. Use `asm-lsp gen-config` to create an optional project configuration for a specific assembler or instruction set.

Java uses the standard `jdtls` LSP configuration. The Java-specific `nvim-jdtls` extension and Java DAP launch configurations are not included.

### Formatters and linters managed by Mason

The configured Mason tool installer requests:

```text
stylua clang-format ruff shfmt prettier google-java-format shellcheck cpplint
```

Rust formatting uses `rustfmt` from the Rust toolchain. Formatting runs on save where a formatter is configured; `<leader>cf` formats the current buffer or selection.

### Tree-sitter parsers

Parsers are requested for Assembly, Bash, C, C++, Java, JSON, Lua, Markdown, Python, Rust, SQL, Vim, Vim help, and YAML. The upstream [Assembly grammar](https://github.com/RubixDev/tree-sitter-asm) is marked unstable.

### Debugging

Mason requests the `codelldb`, `python`, and `bash` debug adapters. The DAP UI opens when a debug session starts and closes when it ends. This configuration provides DAP controls and adapter installation; it does not define project-specific launch configurations.

## Keymaps

`<leader>` means **Space**. Unless noted, mappings are in Normal mode.

### Editing and windows

| Keys | Action |
| --- | --- |
| `Ctrl-s` | Save in Normal, Insert, Select, and Visual modes |
| `Space qq` | Quit all windows |
| `Ctrl-a` | Select the whole buffer |
| `Space y` / `Space Y` | Yank selection / line to the system clipboard |
| `Space d` | Delete without replacing the yank register |
| `Space p` (Visual) | Paste without replacing the yank register |
| `Ctrl-d` / `Ctrl-u` | Scroll down / up and center the cursor |
| `n` / `N` | Next / previous search result, centered |
| `Ctrl-h/j/k/l` | Move to the left / lower / upper / right window |
| `|` or `Space |` / `Space -` | Split Neovim window right / below |
| `Space wd` / `Space x` | Close the current window |
| `Space wo` | Close other windows |
| `Tab` / `Shift-Tab` (Normal) | Next / previous window |
| `Alt-k/j` | Increase / decrease window height |
| `Alt-h/l` | Decrease / increase window width |
| `Space w=` | Equalize window sizes |
| `Space wx` | Swap with the next window |
| `Space wH/J/K/L` | Move the window left / down / up / right |
| `Shift-h` / `Shift-l` | Previous / next buffer |
| `Space pr` | Change working directory to the detected project root |
| `Space uw` / `Space us` | Toggle line wrapping / spell checking |

### Completion and LSP

| Keys | Action |
| --- | --- |
| `Up` / `Down` | Select the previous / next code completion item |
| `Tab` / `Enter` | Accept the selected completion item |
| `Shift-Tab` | Move to the previous snippet placeholder |
| `Tab` when no completion is active | Move to the next snippet placeholder, then fall back to the normal key behavior |
| `Ctrl-Space` | Show or hide completion and documentation |
| `Ctrl-y` / `Ctrl-e` | Accept the selected item / cancel completion |
| `Ctrl-n` / `Ctrl-p` | Select next / previous completion item |
| `Ctrl-b` / `Ctrl-f` | Scroll completion documentation up / down |
| `Ctrl-k` | Toggle signature help |
| `gd` / `gD` | Go to definition / declaration |
| `gr` / `gi` | Find references / go to implementation |
| `K` | Show hover documentation |
| `Space ca` / `Space cr` | Code action / rename symbol |
| `Space cd` | Show diagnostics at the cursor |
| `[d` / `]d` | Previous / next diagnostic |
| `Space cf` | Format buffer or visual selection |

In command-line mode, `:` completions open automatically. `Up` / `Left` and `Down` / `Right` move through the list; `Tab` shows or advances the completion, `Shift-Tab` moves back, `Ctrl-y` accepts it, and `Enter` executes the command.

### Dashboard

The Alpha dashboard declares `n` (new file), `r` (recent files), `g` (text search), `c` (config files), `s` (restore session), `x` (Lazy Extras), `l` (Lazy), `q` (quit), and `f` (find file). **Current limitation:** `f`, `r`, `g`, and `c` call LazyVim pickers; `s` calls `persistence`; and `x` calls `LazyExtras`. Those integrations are not declared in this configuration, so these buttons may not work. `n`, `l`, and `q` use built-in or installed commands.

### Search, files, and terminals

| Keys | Action |
| --- | --- |
| `Space ff` | Find files |
| `Space fg` | Search text in the project (Telescope live grep) |
| `Space fb` | List open buffers |
| `Space fh` | Search help tags |
| `Space fr` | Open recent files |
| `Space e` / `Space o` | Toggle / focus Neo-tree |
| `Space bp` | Pin / unpin the current buffer |
| `Space bd` / `Space bo` | Close current / other buffers |
| `s` / `S` | Flash jump / Tree-sitter jump |
| `Space sr` | Search and replace across files |
| `Space xx` / `Space xX` | Toggle workspace / current-buffer diagnostics |
| `Ctrl-backslash` | Toggle floating terminal |
| `Space th` | Toggle horizontal terminal |
| `Space sn` / `Space sd` | Notification history / dismiss notifications |
| `gcc` / `gc` | Toggle comment for the current line / a motion or selection |

Telescope insert-mode mappings: `Ctrl-j` and `Ctrl-k` move through results; `Esc` closes the picker.

### Git

| Keys | Action |
| --- | --- |
| `]h` / `[h` | Next / previous Git hunk |
| `Space ghs` / `Space ghr` | Stage / reset current hunk (also works on a Visual selection) |
| `Space ghS` / `Space ghR` | Stage / reset the whole buffer |
| `Space ghu` | Undo staging the current hunk |
| `Space ghp` | Preview the current hunk inline |
| `Space ghb` | Show full blame for the current line |
| `Space gtb` | Toggle inline blame |
| `Space ghd` | Diff the current file |
| `Space gg` / `Space gf` | Open LazyGit / LazyGit for the current file |
| `Space gd` / `Space gD` | Open / close Diffview |
| `Space gh` / `Space gH` | Current-file / project Git history |
| `Space gy` / `Space gY` | Copy / open a Git permalink for the current line or selection |

Git conflict helpers from `git-conflict.nvim`: `co` choose ours, `ct` choose theirs, `cb` choose both, `c0` choose neither, and `]x` / `[x` move to the next / previous conflict.

### Debugging

| Keys | Action |
| --- | --- |
| `Space db` / `Space dB` | Toggle breakpoint / set conditional breakpoint |
| `Space dc` / `Space dC` | Start or continue / run to cursor |
| `Space di` / `Space do` / `Space dO` | Step into / over / out |
| `Space dp` | Pause debugging |
| `Space dr` / `Space dl` | Toggle the DAP REPL / run the last session |
| `Space dt` | Terminate the session |
| `Space dw` | Inspect the variable under the cursor |
| `Space du` | Toggle the DAP UI |
| `Space de` (Normal or Visual) | Evaluate expression |

## Prerequisites

### Required

- Neovim **0.12.0 or newer**. The configured nvim-treesitter `main` branch requires Neovim 0.12+.
- Git, `curl` or `wget`, `unzip`, `tar`, and `gzip` for bootstrapping lazy.nvim and installing Mason packages ([Mason requirements](https://github.com/mason-org/mason.nvim#requirements)).
- `tree-sitter` CLI **0.26.1 or newer** (install from your system package manager, not npm) and a C compiler for parser installation ([nvim-treesitter requirements](https://github.com/nvim-treesitter/nvim-treesitter#requirements)).
- Node.js and npm for the JavaScript-based language servers and tools (including Bash Language Server, Pyright, JSON language server, and Prettier).
- `ripgrep` (`rg`) for Telescope live grep.
- `lazygit` for the LazyGit integration.
- Java JDK for Java development with `jdtls`.
- Rust toolchain, including `rustfmt`, for Rust projects and formatting.
- The project's assembler (for example, NASM or GNU binutils/GAS) to assemble code.

### Optional

- `make` enables the native Telescope FZF sorter. It is skipped automatically if `make` is unavailable.
- A clipboard provider such as `wl-clipboard` on Wayland or `xclip`/`xsel` on X11 enables system clipboard integration on Linux.

Mason manages the configured language servers, formatters, linters, and debug adapters. Open `:Mason` to inspect or install tools. The plugin manager opens with `:Lazy`.

## Plugin Groups

Plugin specifications are in `lua/plugins/` and are installed by lazy.nvim.

- **Completion:** blink.cmp, friendly-snippets, nvim-autopairs, Comment.nvim
- **LSP and tools:** lazydev.nvim, Mason, mason-lspconfig, mason-tool-installer, nvim-lspconfig, conform.nvim, nvim-lint
- **Syntax:** nvim-treesitter
- **Debugging:** nvim-dap, nvim-dap-ui, nvim-nio, nvim-dap-virtual-text, mason-nvim-dap
- **Search and navigation:** Telescope, telescope-fzf-native, Neo-tree, Flash, which-key, Trouble, grug-far, toggleterm
- **Git:** Gitsigns, lazygit.nvim, Diffview, git-conflict.nvim, gitlinker.nvim
- **UI:** Gruvbox, lualine, bufferline, Noice, nvim-notify, indent-blankline, Alpha, nvim-web-devicons
- **Shared dependencies:** blink.lib, plenary.nvim, nui.nvim, nvim-nio, and nvim-web-devicons are installed by lazy.nvim as plugin dependencies.

`lazy-lock.json` records the resolved plugin revisions.

## Installation

1. Install the prerequisites above and place this directory at `~/.config/nvim`.
2. Start Neovim. `lazy.nvim` bootstraps and installs the plugin specifications.
3. Run `:Lazy sync` if you need to synchronize plugins manually. Mason installs the configured servers and tools except the Assembly server; use `:Mason` to inspect managed tools.
4. For PostgreSQL projects, run `postgres-language-server init` from the project root as described above.
5. Use `:checkhealth vim.lsp` or `:LspInfo` to inspect LSP setup.
