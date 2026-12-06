# 💤 LazyVim

A starter template for [LazyVim](https://github.com/LazyVim/LazyVim).
Refer to the [documentation](https://lazyvim.github.io/installation) to get started.

---

## File Structure
```
~/.config/nvim
├── lua
│   ├── config
│   │   ├── autocmds.lua
│   │   ├── keymaps.lua
│   │   ├── lazy.lua
│   │   └── options.lua
│   └── plugins
│       ├── spec1.lua
│       ├── **
│       └── spec2.lua
└── init.lua
```

## Keymaps Reference

> **Leader keys**: `<Space>` (`<leader>`), `\` (`<localleader>`).  
> Built on top of [LazyVim](https://www.lazyvim.org/keymaps) defaults with custom mappings from `lua/config/keymaps.lua` and `lua/plugins/*.lua`.

### General & File Operations

| Key | Mode | Description |
| --- | --- | --- |
| `<C-s>` | `n`, `i`, `x`, `s` | Save file |
| `q` | `n` | Quit window with save confirmation |
| `<leader>qq` | `n` | Quit all with save confirmation |
| `<Esc>` | `n` | Clear search highlight |
| `<C-a>` | `n` | Select all |

### Movement, Scrolling & Editing

| Key | Mode | Description |
| --- | --- | --- |
| `j` / `k` | `n`, `x` | Move down/up by visual line (respects counts) |
| `<C-d>` / `<C-u>` | `n` | Scroll down/up and center cursor |
| `n` / `N` | `n` | Jump to next/previous search match centered |
| `<A-j>` / `<A-k>` | `n`, `i`, `v` | Move current line or visual selection down/up |
| `<` / `>` | `v` | Indent left/right while staying in Visual mode |
| `J` | `n` | Join lines keeping cursor position |

### Registers & Clipboard

| Key | Mode | Description |
| --- | --- | --- |
| `<leader>p` | `x` | Paste without overwriting the default register |
| `<leader>y` | `n`, `v` | Yank to system clipboard |
| `<leader>Y` | `n` | Yank line to system clipboard |
| `<leader>D` | `n`, `v` | Delete without yanking |

### Window Management

| Key | Mode | Description |
| --- | --- | --- |
| `\|`, `<leader>\|`, `<leader>v` | `n` | Split window vertically (right) |
| `<leader>-`, `<leader>r` | `n` | Split window horizontally (below) |
| `<leader>wd` | `n` | Close current window |
| `<leader>wo` | `n` | Close other windows |
| `<C-h>` / `<C-j>` / `<C-k>` / `<C-l>` | `n` | Move focus to left/lower/upper/right window |
| `<C-Up>` / `<C-Down>` | `n` | Increase/decrease window height |
| `<C-Left>` / `<C-Right>` | `n` | Decrease/increase window width |
| `<leader>w=` | `n` | Equalize window sizes |
| `<leader>wx` | `n` | Swap with next window |
| `<leader>wH` / `<leader>wJ` / `<leader>wK` / `<leader>wL` | `n` | Move window to far left/bottom/top/right |

### Buffers & Tabs

| Key | Mode | Description |
| --- | --- | --- |
| `<Tab>` / `<S-Tab>` | `n` | Next / Previous buffer |
| `<F2>` / `<F3>` | `n` | First / Last buffer |
| `<S-l>` / `<S-h>` or `]b` / `[b` | `n` | Next / Previous buffer (Bufferline) |
| `]B` / `[B` | `n` | Move buffer right / left |
| `<leader>bd` / `<leader>bD` | `n` | Delete / Force delete buffer |
| `<leader>bp` | `n` | Toggle pin buffer |
| `<leader>bP` | `n` | Delete non-pinned buffers |
| `<leader>bo` | `n` | Delete other buffers |
| `<leader>br` / `<leader>bl` | `n` | Delete buffers to the right / left |
| `<leader>bj` | `n` | Pick buffer |

### Search & Navigation (`snacks.nvim`, `flash.nvim`, `todo-comments.nvim`)

| Key | Mode | Description |
| --- | --- | --- |
| `<leader><space>` | `n` | Find files (includes hidden files) |
| `<leader>/` | `n` | Live grep across workspace (includes hidden files) |
| `<leader>fb` | `n` | Search open buffers |
| `<leader>fr` | `n` | Search recent files |
| `<leader>ft` | `n` | Find TODO comments |
| `]t` / `[t` | `n` | Next / Previous TODO comment |
| `s` | `n`, `x`, `o` | Flash jump |
| `S` | `n`, `x`, `o` | Flash Treesitter selection |

### Diagnostics & Trouble

| Key | Mode | Description |
| --- | --- | --- |
| `]d` / `[d` | `n` | Jump to next / previous diagnostic (opens float) |
| `<leader>cd` | `n` | Show line diagnostics float |
| `<leader>xx` | `n` | Toggle workspace diagnostics (`Trouble`) |
| `<leader>xX` | `n` | Toggle current buffer diagnostics (`Trouble`) |

### Git (`gitsigns.nvim`)

| Key | Mode | Description |
| --- | --- | --- |
| `]h` / `[h` | `n` | Next / Previous git hunk (or diff change in diff mode) |
| `<leader>ghp` | `n` | Preview hunk inline |
| `<leader>ghr` | `n` | Reset hunk |
| `<leader>ghb` | `n` | Blame current line (full) |

### Completion, Surround & Treesitter

| Key | Mode | Description |
| --- | --- | --- |
| `<CR>` | `i` (completion menu) | Accept selected completion item |
| `<Tab>` / `<S-Tab>` | `i` (completion / snippet) | Select next/prev item or jump forward/backward in snippet |
| `gsa` / `gsd` / `gsr` | `n`, `v` | Add / Delete / Replace surrounding (`mini.surround`) |
| `gsf` / `gsF` | `n` | Find surrounding right / left |
| `gsh` | `n` | Highlight surrounding |
| `gsn` | `n` | Update `n_lines` for surrounding search |
| `]f` / `[f` (`]F` / `[F`) | `n`, `x`, `o` | Next / Previous function start (end) |
| `]c` / `[c` (`]C` / `[C`) | `n`, `x`, `o` | Next / Previous class start (end) |
| `]a` / `[a` (`]A` / `[A`) | `n`, `x`, `o` | Next / Previous parameter start (end) |

### Debugging (`nvim-dap` & `nvim-dap-ui`)

| Key | Mode | Description |
| --- | --- | --- |
| `<leader>db` | `n` | Toggle breakpoint |
| `<leader>dB` | `n` | Set conditional breakpoint |
| `<leader>dc` | `n` | Run / Continue |
| `<leader>dC` | `n` | Run to cursor |
| `<leader>di` / `<leader>do` / `<leader>dO` | `n` | Step into / Step over / Step out |
| `<leader>dp` | `n` | Pause execution |
| `<leader>dr` | `n` | Toggle debug REPL |
| `<leader>ds` | `n` | Debug session |
| `<leader>dt` | `n` | Terminate debug session |
| `<leader>dw` | `n` | Inspect variable under cursor (`widgets.hover`) |
| `<leader>du` | `n` | Toggle DAP UI |
| `<leader>de` | `n`, `v` | Evaluate expression |

### UI, Notifications & Terminal

| Key | Mode | Description |
| --- | --- | --- |
| `<leader>ut` | `n` | Toggle Treesitter context |
| `<leader>n` | `n` | Notification history |
| `<leader>un` | `n` | Dismiss all notifications |
| `<leader>snl` / `<leader>snh` / `<leader>sna` / `<leader>snd` | `n` | Noice last / history / all / dismiss messages |
| `<c-f>` / `<c-b>` | `i`, `n`, `s` | Scroll LSP documentation forward / backward (`noice.nvim`) |
| `<Esc><Esc>` | `t` | Exit terminal mode |

---

## Cross-Platform Notes (Linux & Windows)

- **Requirements**: Neovim `>= 0.11.2`, `git`, `curl`, `ripgrep` (`rg`), `fd`, `tree-sitter-cli`, a C compiler (`gcc`/`clang`/`zig`), and a [Nerd Font](https://www.nerdfonts.com/) in your terminal.
- **Language toolchains (for Mason)**: `python` (with `venv`), `node`/`npm`, and `jdk` (for `jdtls`).
- **Config location**: `~/.config/nvim` on Linux, `%LOCALAPPDATA%\nvim` on Windows. `lazy-lock.json` pins plugin versions consistently across machines.

