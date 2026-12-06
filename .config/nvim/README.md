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

Mason installs configured servers, formatters, linters, and debug adapters where available. Assembly uses a separately installed upstream `asm-lsp` executable resolved from `PATH` or `ASM_LSP`; the server is only enabled when that executable is found, so opening Assembly files on a machine without it does not raise errors.

| Language | LSP | Formatter | Linter / diagnostics |
| --- | --- | --- | --- |
| Assembly (NASM / GAS / Go) | `asm_lsp` | — | asm-lsp |
| Lua | `lua_ls` | StyLua | — |
| C / C++ | `clangd` | clang-format | cpplint |
| Python | `pyright` | Ruff | Ruff |
| Rust | `rust_analyzer` | rustfmt | rust-analyzer |
| Java | `jdtls` | google-java-format | jdtls |
| Bash / shell | `bashls` | shfmt | ShellCheck via bashls |
| JSON / JSONC | `jsonls` | Prettier | jsonls |
| PostgreSQL / SQL | `postgres_lsp` | LSP formatter fallback | PostgreSQL Language Server |

`nvim-lspconfig` supplies standard launch commands and root detection. The PostgreSQL Language Server expects a `postgres-language-server.jsonc` project root; create it with `postgres-language-server init` from the project directory.

Install [asm-lsp](https://github.com/bergercookie/asm-lsp) and put it on Neovim's `PATH`; use an upstream prebuilt release where one is published. If your operating system or architecture has no release binary, follow the upstream Cargo installation instructions. If the executable has a custom location, set `ASM_LSP` to its full path before starting Neovim. Projects are detected using `.asm-lsp.toml` or `.git`. Use `asm-lsp gen-config` to create an optional project configuration.

The Java setup uses the standard `jdtls` LSP configuration. It does not include the Java-specific `nvim-jdtls` extension or project-specific Java DAP launch configurations.

### Formatters, linters, and debug adapters

Mason requests these formatters and linters:

```text
stylua clang-format ruff shfmt prettier google-java-format shellcheck cpplint
```

Rust formatting uses `rustfmt` from the Rust toolchain. Formatting runs on save when a formatter is configured; `Space cf` formats the current buffer or selection. Mason also requests the `codelldb`, `python`, and `bash` debug adapters. DAP controls and a UI are configured, but launch configurations are project-specific and are not included.

### Tree-sitter parsers

The setup requests Assembly, Bash, C, C++, Java, JSON, Lua, Markdown, Python, Rust, SQL, Vim, Vim help, and YAML parsers. The upstream [Assembly grammar](https://github.com/RubixDev/tree-sitter-asm) is marked unstable.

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
| `Tab` / `Shift-Tab` (Normal) | Next / previous window |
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
| `gr` / `gi` | Find references / go to implementation |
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
| `Space ff` / `Space fg` | Find files in the current directory (incl. hidden) / search text from Neovim's working directory |
| `Space fb` / `Space fh` / `Space fr` | List buffers / search help / recent files |
| `Space e` | Open Snacks explorer in the current directory (incl. hidden files) |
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
- `tree-sitter` CLI **0.26.1 or newer**, installed from a system package manager rather than npm, plus a C compiler for parser builds.
- Node.js and npm for JavaScript-based servers and tools, including Bash Language Server, Pyright, JSON language server, and Prettier.
- `ripgrep` (`rg`) for Telescope live grep and Snacks pickers; `fd` for Snacks file listing; `lazygit` for the LazyGit integration.
- A JDK for Java development; Rust toolchain including `rustfmt` for Rust.
- `asm-lsp` from an upstream release or Cargo installation and an assembler such as NASM or GNU binutils/GAS for Assembly projects.
- A Nerd Font is recommended for the dashboard and plugin icons. The configuration remains usable without it, but some icons may render as boxes.

### Linux and macOS

Install `git`, `curl` or `wget`, `unzip`, `tar`, and `gzip`. System clipboard integration is detected automatically: `wl-copy` on Wayland, `xclip`/`xsel` on X11, `pbcopy` on macOS, or OSC 52 in a supported terminal. When no provider is available, Neovim starts without clipboard integration instead of reporting provider errors. `make` is optional and enables Telescope's native FZF sorter when available.

### Windows

Use a Neovim build for Windows, Git for Windows, PowerShell 7 (`pwsh`) or Windows PowerShell, GNU tar, and an archive utility supported by Mason (for example 7-Zip). Install the Tree-sitter CLI, C compiler, Node.js, `rg`, `fd`, and optional `make` using Windows package managers such as `winget`, `scoop`, or `choco`. Ensure all installed tools are on the `PATH` visible to Neovim. Clipboard integration uses `win32yank` or Windows `clip` when detected, and is skipped otherwise. Cargo is also needed if you build `asm-lsp` from source. Mason's Windows requirements are documented in its [official README](https://github.com/mason-org/mason.nvim#requirements).

Mason installs tools under Neovim's data directory and exposes their binaries to Neovim. Use `:Mason` to inspect managed tools and `:Lazy` to inspect plugins.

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

`lazy-lock.json` records plugin revisions. The config uses Neovim's standard config, data, state, and cache directories rather than machine-specific data paths. `lua/config/util/dir.lua` scopes file browsers to the current buffer's directory, while `Space pr` switches Neovim's working directory to the detected project root.
