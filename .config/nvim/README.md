# Neovim Configuration

A modular Neovim setup managed by [lazy.nvim](https://github.com/folke/lazy.nvim). The same Lua configuration is intended for Linux, macOS, and Windows. It uses **Space** as the leader key and `\` as the local leader.

## Features

- Gruvbox dark theme, completion, snippets, and automatic pairs.
- LSP, diagnostics, formatting, and linting for the languages listed below.
- Tree-sitter syntax parsing and indentation guides.
- Telescope search, Snacks file browsing, and an Alpha dashboard whose buttons use installed plugins.
- Git signs, hunk actions, history/diff views, conflict helpers, and GitHub/GitLab permalinks.
- DAP client and UI with Mason-managed adapters for C/C++, Python, and Bash.
- Floating and horizontal terminals, statusline, bufferline, notifications, and project-wide search/replace.

## Languages and tools

Mason installs configured servers, formatters, linters, and debug adapters where available. Servers with a custom external command (`asm_lsp`, `postgres_lsp`) are only enabled when their executable is found, so missing optional tools do not cause startup/filetype errors.

| Language | LSP | Formatter | Linter / diagnostics |
| --- | --- | --- | --- |
| Assembly (NASM / GAS / Go) | `asm_lsp` (optional, external) | — | asm-lsp |
| Lua | `lua_ls` | StyLua | lua_ls |
| C / C++ | `clangd` | clang-format | cpplint |
| Python | `pyright` | Ruff (`ruff_format` + import organize) | Ruff |
| Rust | `rust_analyzer` | rustfmt (Rust toolchain) | rust-analyzer |
| Java | `jdtls` | google-java-format | jdtls |
| Bash / shell | `bashls` | shfmt | ShellCheck |
| JSON / JSONC | `jsonls` | Prettier | jsonls |
| YAML | `yamlls` | Prettier | yamllint |
| Markdown | `marksman` | Prettier | markdownlint |
| TOML | `taplo` | taplo | taplo |
| HTML | `html` | Prettier | — |
| CSS / SCSS / Less | `cssls` | Prettier | cssls |
| JavaScript / TypeScript / TSX | `ts_ls` | Prettier | ts_ls |
| CMake | `neocmake` (`neocmakelsp`, Mason) | — | neocmakelsp |
| Dockerfile | `dockerls` | — | hadolint |
| SQL / PostgreSQL | `postgres_lsp` (optional, external) | sql-formatter | PostgreSQL Language Server |
| Vimscript | `vimls` | — | vimls |

`nvim-lspconfig` supplies standard launch commands and root detection for most servers.

### Notes for optional/external tools

- **Assembly (`asm_lsp`)**: install [asm-lsp](https://github.com/bergercookie/asm-lsp) and put it on `PATH`, or set `ASM_LSP` to its full executable path before starting Neovim. The server is enabled only when the executable is found. Project config can be created with `asm-lsp gen-config` (`.asm-lsp.toml`).
- **PostgreSQL (`postgres_lsp`)**: install `postgres-language-server` and create a project root marker with `postgres-language-server init` (`postgres-language-server.jsonc`). The server is enabled only when the executable is found and a project marker exists.
- **Java**: uses the standard `jdtls` config (no `nvim-jdtls` extension/project-specific DAP launch configs).
- **Rust**: formatting uses `rustfmt` from the Rust toolchain (not Mason).

### Formatters, linters, and debug adapters

Mason ensures these tools (when available on the platform):

```text
stylua clang-format ruff shfmt prettier google-java-format
shellcheck cpplint sql-formatter hadolint yamllint markdownlint
```

LSP servers managed through Mason/lspconfig are also installed automatically (except optional external `asm_lsp` / `postgres_lsp`). Formatting runs on save when a formatter is configured; `Space cf` formats the current buffer or selection.

Mason also requests the `codelldb`, `python`, and `bash` debug adapters. DAP controls and UI are configured, but launch configurations are project-specific and not included.

### Tree-sitter parsers

The setup requests parsers for: Assembly, Bash, C, CMake, C++, CSS, Dockerfile, HTML, Java, JavaScript, JSON, Lua, Markdown, Markdown inline, Python, Rust, SQL, TOML, TSX, TypeScript, Vim, Vim help, and YAML. The upstream [Assembly grammar](https://github.com/RubixDev/tree-sitter-asm) is marked unstable.

## Keymaps

`<leader>` means **Space**. Unless noted, mappings are in Normal mode.

### Editing and windows

| Keys | Action |
| --- | --- |
| `Ctrl-s` | Save in Normal, Insert, Select, and Visual modes |
| `q` | Quit the current window; confirm save, discard, or cancel if modified |
| `Space qq` | Quit all windows with save confirmation |
| `Ctrl-a` | Select the whole buffer |
| `Space y` / `Space Y` | Yank selection / line to the system clipboard |
| `Space D` | Delete without replacing the yank register |
| `Space p` (Visual) | Paste without replacing the yank register |
| `Ctrl-d` / `Ctrl-u` | Scroll down / up and center the cursor |
| `n` / `N` | Next / previous search result, centered |
| `Ctrl-h/j/k/l` | Move to the left / lower / upper / right window |
| `|`, `Space |`, or `Space v` | Split the Neovim window to the right |
| `Space -` | Split the Neovim window below |
| `Space wd` | Close the current window |
| `Space wo` | Close other windows |
| `Tab` / `Shift-Tab` (Normal) | Next / previous buffer |
| `Alt-k/j` | Increase / decrease window height |
| `Alt-h/l` | Decrease / increase window width |
| `Space w=` | Equalize window sizes |
| `Space wx` | Swap with the next window |
| `Space wH/J/K/L` | Move the window left / down / up / right |
| `Shift-h` / `Shift-l` | Previous / next buffer |
| `Space pr` | Change working directory to the detected project root |
| `Space uw` / `Space us` | Toggle line wrapping / spell checking |

`q` replaces Normal mode's built-in macro-recording key.

### Completion and LSP

| Keys | Action |
| --- | --- |
| `Up` / `Down` | Select the previous / next completion item |
| `Tab` / `Enter` | Accept the selected completion item |
| `Shift-Tab` | Move to the previous snippet placeholder |
| `Tab` with no completion menu | Move to the next snippet placeholder, then use the normal fallback |
| `Ctrl-Space` | Show or hide completion and documentation |
| `Ctrl-y` / `Ctrl-e` | Accept the selected item / cancel completion |
| `Ctrl-n` / `Ctrl-p` | Select next / previous completion item |
| `Ctrl-b` / `Ctrl-f` | Scroll completion documentation up / down |
| `Ctrl-k` | Toggle signature help |
| `gd` / `gD` | Go to definition / declaration |
| `grr` / `gri` | Find references / go to implementation (Neovim default) |
| `K` | Show hover documentation |
| `Space ca` / `Space cr` | Code action / rename symbol |
| `Space cd` | Show diagnostics at the cursor |
| `[d` / `]d` | Previous / next diagnostic |
| `Space cf` | Format buffer or visual selection |

In command-line mode, `:` completions open automatically. `Up` / `Left` and `Down` / `Right` move through the list; `Tab` shows or advances completion, `Shift-Tab` moves back, `Ctrl-y` accepts, and `Enter` executes the command.

### Dashboard, search, and terminals

The Alpha dashboard buttons open Telescope file search, a new file, recent files, project text search, the Neovim config directory, Lazy, or quit. All buttons call commands/modules present in this configuration.

| Keys | Action |
| --- | --- |
| `Space ff` / `Space fF` | Find files in the project root / Neovim's working directory |
| `Space fg` | Search text from Neovim's working directory |
| `Space fb` / `Space fh` / `Space fr` | List buffers / search help / recent files |
| `Space e` / `Space E` | Toggle Snacks explorer at Neovim's launch/cwd / project root (toggle close when focused) |
| `Space fe` / `Space fE` | Same as `Space E` / `Space e` |
| `Space bp` | Pin / unpin the current buffer |
| `Space bd` / `Space bo` | Close current / other buffers |
| `s` / `S` | Flash jump / Tree-sitter jump |
| `Space sr` | Search and replace across files |
| `Space xx` / `Space xX` | Toggle workspace / current-buffer diagnostics |
| `Ctrl-backslash` | Toggle floating terminal |
| `Space th` | Toggle horizontal terminal |
| `Space sn` / `Space sd` | Notification history / dismiss notifications |
| `gcc` / `gc` | Toggle comment for the current line / a motion or selection |

Telescope insert mode: `Ctrl-j` / `Ctrl-k` move through results; `Esc` closes the picker.

### Git and debugging

| Keys | Action |
| --- | --- |
| `]h` / `[h` | Next / previous Git hunk |
| `Space ghs` / `Space ghr` | Stage / reset a hunk or Visual selection |
| `Space ghS` / `Space ghR` | Stage / reset the whole buffer |
| `Space ghu` / `Space ghp` | Undo hunk staging / preview hunk |
| `Space ghb` / `Space gtb` | Full blame / toggle inline blame |
| `Space ghd` | Diff the current file |
| `Space gg` / `Space gf` | Open LazyGit / current-file LazyGit history |
| `Space gd` / `Space gD` | Open / close Diffview |
| `Space gC` / `Space gH` | Current-file / project Git history |
| `Space gy` / `Space gY` | Copy / open a Git permalink |
| `co` / `ct` / `cb` / `c0` | Choose ours / theirs / both / neither in a conflict |
| `]x` / `[x` | Next / previous Git conflict |
| `Space db` / `Space dB` | Toggle breakpoint / set conditional breakpoint |
| `Space dc` / `Space dC` | Start or continue / run to cursor |
| `Space di` / `Space do` / `Space dO` | Step into / over / out |
| `Space dp` / `Space dt` | Pause / terminate debugging |
| `Space dr` / `Space dl` | Toggle DAP REPL / run last session |
| `Space dw` / `Space du` | Inspect variable / toggle DAP UI |
| `Space de` (Normal or Visual) | Evaluate expression |

## Requirements

### All platforms

- Neovim **0.12.0 or newer**. The configured nvim-treesitter `main` branch requires it. Older versions stop with a clear message at startup instead of failing inside plugins.
- Git and network access for the first plugin and tool installation.
- `tree-sitter` CLI **0.26.1 or newer** (install from a system package manager, not npm) plus a C compiler for parser builds.
- Node.js and npm for JavaScript-based servers/tools (bash-language-server, pyright, vscode-langservers/html/css/json, typescript-language-server, yaml-language-server, prettier, markdownlint, etc.).
- `ripgrep` (`rg`) for Telescope live grep and Snacks pickers; `fd` for Snacks/Telescope file listing; `lazygit` for the LazyGit integration.
- Language toolchains as needed: JDK (Java), Rust toolchain including `rustfmt` (Rust), Python (Pyright/ruff workflows), assembler (NASM/GAS) for Assembly projects.
- Optional external servers: `asm-lsp` (set `ASM_LSP` or put on `PATH`) and `postgres-language-server`.
- A Nerd Font is recommended for icons. The config remains usable without it.

### Linux and macOS

Install `git`, `curl` or `wget`, `unzip`, `tar`, and `gzip`. Clipboard integration is detected automatically (`wl-copy`/`wl-paste` on Wayland, `xclip`/`xsel` on X11, `pbcopy`/`pbpaste` on macOS, or OSC 52 in supported terminals). If no provider is available, Neovim starts without clipboard integration. `make` is optional and enables Telescope's native FZF sorter when available.

### Windows

Use a Windows Neovim build, Git for Windows, PowerShell 7 (`pwsh`) or Windows PowerShell, GNU tar, and an archive utility supported by Mason (for example 7-Zip). Install the Tree-sitter CLI, a C compiler, Node.js, `rg`, `fd`, and optional `make` via `winget`/`scoop`/`choco`, and make sure they are on Neovim's `PATH`. Clipboard integration uses `win32yank` or Windows `clip` when detected. Mason's Windows requirements: <https://github.com/mason-org/mason.nvim#requirements>.

### Cross-platform notes

- Config uses Neovim stdpath locations and `vim.fs.joinpath`/`vim.fs.root`; no hardcoded Linux-only paths.
- `asm_lsp` and `postgres_lsp` are enabled only when their executables exist (and postgres has a project marker), so missing optional tools won't break other machines.
- Mason installs tools under Neovim's data directory. Use `:Mason` to inspect tools and `:Lazy` to inspect plugins.

## Installation

Clone this directory as Neovim's config directory. On Linux/macOS:

```sh
git clone <repository-url> "${XDG_CONFIG_HOME:-$HOME/.config}/nvim"
```

On Windows PowerShell:

```powershell
git clone <repository-url> "$env:LOCALAPPDATA\nvim"
```

Replace `<repository-url>` with the URL of this configuration repository. Start Neovim and allow lazy.nvim and Mason to install plugins and tools. Run `:Lazy sync` to synchronize plugins manually. For PostgreSQL projects, run `postgres-language-server init` at the project root. Use `:checkhealth`, `:checkhealth vim.lsp`, `:Mason`, and `:ConformInfo` to inspect the installation.

## Structure

```text
init.lua
lazy-lock.json
lua/
  config/       options, keymaps, autocmds, LSP, DAP, and utilities
  plugins/      lazy.nvim plugin specifications
README.md
```

`lazy-lock.json` records plugin revisions. The config uses Neovim's standard config, data, state, and cache directories rather than machine-specific data paths. File browsing: when Neovim starts with a directory argument (`nvim <dir>`), config sets cwd to that directory. `Space e` toggles Snacks explorer at Neovim's current working directory (`:pwd`), so it stays in the folder you opened. `Space E` toggles the detected project root. `Space fe`/`Space fE` are aliases. `Space pr` switches Neovim's working directory to the detected project root.
