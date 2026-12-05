# Neovim Configuration

A personal Neovim setup built on [LazyVim](https://github.com/LazyVim/LazyVim) and [lazy.nvim](https://github.com/folke/lazy.nvim). It includes language support and tools for C/C++, Python, Rust, Java, Bash, SQL, JSON, Markdown, and LaTeX, along with fuzzy finding, formatting, debugging, and Git integration.

## Requirements

- Neovim 0.11 or newer
- Git
- [JetBrainsMono Nerd Font](https://github.com/ryanoasis/nerd-fonts/tree/master/patched-fonts/JetBrainsMono) for the icons used by the UI
- `ripgrep` for project-wide search
- A C/C++ compiler and `cmake`, `make`, or `gmake` to build Telescope's native fuzzy-finder extension. The extension is skipped when no supported build tool is found.
- Language tools for the languages you use. Mason installs many configured language servers and formatters, but some tools need a system compiler or runtime.

Install the font on your operating system, then select **JetBrainsMono Nerd Font** (or **JetBrainsMono Nerd Font Mono**) in your terminal profile. Neovim does not set the terminal font itself. If icons appear as empty boxes, check that the Nerd Font variant is installed and selected.

## Language tools

This configuration uses Mason to install the listed language servers, formatters, and debug adapters. Open `:Mason` to check their status. Install the system packages below for the language runtime, compiler, or debugger; these are examples for **Arch Linux**.

| Language | Install on Arch Linux | Managed by Mason |
| --- | --- | --- |
| Python | `sudo pacman -S python` | `pyright`, `ruff` (language server and formatter) |
| C / C++ | `sudo pacman -S gcc gdb` | `clangd`, `clang-format`, `codelldb` (debug adapter) |
| Assembly | `sudo pacman -S binutils gcc gdb` | `asm-lsp` |
| Rust | `sudo pacman -S rust rust-analyzer` | `rust-analyzer`, `codelldb` (debug adapter) |
| Bash | Bash is included on Arch; `sudo pacman -S bash` if needed | `bash-language-server`, `shfmt` |
| Java | `sudo pacman -S jdk-openjdk` | `jdtls`, `google-java-format`, `java-debug-adapter`, `java-test` |
| JSON / web files / Markdown | No system runtime required for editing | `prettier`, `markdownlint-cli2`, `markdown-toc` |

For C and C++, Mason provides `clangd` for editor features, while GCC builds programs and GDB debugs them. For Assembly, `binutils` provides GNU `as`. Rust needs the `rust` toolchain for `cargo` and `rustc`; `rust-analyzer` provides editor support. Mason installs `rust-analyzer` and the other listed tools when Neovim starts. On Arch, you can instead install `rust-analyzer` with pacman as shown above.

## Installation

Back up any existing Neovim configuration, then clone this repository into the directory returned by `stdpath("config")`. To print that directory on the current machine:

```sh
nvim --headless -u NONE +'lua print(vim.fn.stdpath("config"))' +qa
```

Clone the repository into the printed directory. Start Neovim; the configuration bootstraps lazy.nvim and installs plugins on first launch. Keep `lazy-lock.json` with the configuration and run `:Lazy restore` on another machine to install the recorded plugin revisions. Use `:Mason` to manage language tools.

## Key bindings

The `<leader>` key is **Space** by default in LazyVim. Many bindings are provided by LazyVim; the most useful ones are listed here. Press **Space** and pause to open the which-key menu of available actions.

### Files and search

| Key | Action |
| --- | --- |
| `<Space><Space>` | Find files in the project |
| `<Space>ff` | Find files in the project |
| `<Space>fF` | Find files from the current directory |
| `<Space>fA` | Find files across the filesystem, including hidden and ignored files |
| `<Space>fg` | Find Git-tracked files |
| `<Space>fb` | Switch buffers |
| `<Space>/` or `<Space>sg` | Search text in the project |
| `<Space>sw` | Search for the word under the cursor |
| `<Space>fr` | Open recent files |
| `<Space>fc` | Find Neovim configuration files |
| `<Space>sk` | Search keymaps |
| `<Space>sd` | Search diagnostics |

### Windows and buffers

| Key | Action |
| --- | --- |
| `Ctrl+h/j/k/l` | Move between windows |
| `Ctrl+Arrow` | Resize the current window |
| `<Space>,` | Switch buffers |

### LSP and code

| Key | Action |
| --- | --- |
| `gd` | Go to definition |
| `gr` | Find references |
| `K` | Show symbol documentation |
| `<Space>ca` | Code action |
| `<Space>rn` | Rename symbol |
| `<Space>d` | Show diagnostic details |
| `<Space>ch` | Switch between C/C++ source and header |
| `<Space>cf` | Format the current file (when a formatter is available) |

### Git and debugging

| Key | Action |
| --- | --- |
| `<Space>gs` | Git status picker |
| `<Space>gc` | Browse Git commits |
| `<Space>lg` | Open Lazygit |
| `<Space>lc` | Open Lazygit for the current file |
| `<Space>db` | Toggle breakpoint |
| `<Space>dB` | Set a conditional breakpoint |
| `<Space>dc` | Start or continue debugging |
| `<Space>di` / `<Space>do` / `<Space>dO` | Step into / out / over |
| `<Space>du` | Toggle the DAP UI |
| `<Space>dt` | Terminate debugging |

Key bindings can vary by file type and by which plugins or language tools are installed. Use `:Telescope keymaps` or the which-key menu to inspect what is active.

## Configuration layout

- `init.lua` loads `lua/config/lazy.lua`.
- `lua/config/` contains Neovim options, keymaps, and autocmds.
- `lua/plugins/` contains plugin specifications and language-specific settings.
- `lazy-lock.json` records the plugin revisions managed by lazy.nvim.

## Upstream projects

This configuration is based on the LazyVim starter and uses its plugin conventions. The original source referenced for this setup is [LazyVim/Lazy](https://github.com/LazyVim/Lazy); the maintained LazyVim project and documentation are available at [LazyVim/LazyVim](https://github.com/LazyVim/LazyVim) and [lazyvim.github.io](https://lazyvim.github.io/).

It also uses [lazy.nvim](https://github.com/folke/lazy.nvim), [Nerd Fonts](https://github.com/ryanoasis/nerd-fonts), and the plugins listed in `lazy-lock.json`. Please refer to each upstream project for its license and documentation.
