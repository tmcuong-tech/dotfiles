# Alacritty Configuration

Personal Alacritty configuration with a Gruvbox color scheme, JetBrains Mono Nerd Font, Zsh, and tmux.

## Alacritty

- Website: [alacritty.org](https://alacritty.org/)
- Source code and releases: [github.com/alacritty/alacritty](https://github.com/alacritty/alacritty)
- Official installation guide: [INSTALL.md](https://github.com/alacritty/alacritty/blob/master/INSTALL.md)

## Install Alacritty

Use one of the following methods to install the application. Package availability may vary by Linux distribution.

### Windows

Install with [WinGet](https://learn.microsoft.com/windows/package-manager/winget/):

```powershell
winget install --id Alacritty.Alacritty
```

Alternatively, download the Windows installer or portable executable from the [official releases](https://github.com/alacritty/alacritty/releases).

Alacritty requires Windows 10 version 1809 or later for ConPTY support. Its configuration file belongs at `%APPDATA%\alacritty\alacritty.toml`.

### macOS

Install with [Homebrew](https://brew.sh/):

```sh
brew install --cask alacritty
```

Alternatively, download and open the `.dmg` from the [official releases](https://github.com/alacritty/alacritty/releases). The configuration file belongs at `~/.config/alacritty/alacritty.toml`.

### Linux

Install from your distribution's package manager. Examples:

```sh
# Debian / Ubuntu
sudo apt install alacritty

# Fedora
sudo dnf install alacritty

# Arch Linux
sudo pacman -S alacritty
```

For other distributions and source builds, follow the [official installation guide](https://github.com/alacritty/alacritty/blob/master/INSTALL.md). The configuration file belongs at `~/.config/alacritty/alacritty.toml`.

## Install this configuration

Place `alacritty.toml` and the `themes/` directory together in Alacritty's configuration directory:

| Platform | Configuration directory |
| --- | --- |
| Linux / macOS | `~/.config/alacritty/` |
| Windows | `%APPDATA%\alacritty\` |

On Linux or macOS, when this repository is checked out elsewhere, copy the files with:

```sh
mkdir -p ~/.config/alacritty/themes
cp alacritty.toml ~/.config/alacritty/alacritty.toml
cp themes/*.toml ~/.config/alacritty/themes/
```

The theme imports in `alacritty.toml` currently use the Linux/macOS path `~/.config/alacritty/themes/`. On Windows, change the active theme import to the matching path under `%APPDATA%\alacritty\themes\` (for example, `C:\Users\<username>\AppData\Roaming\alacritty\themes\gruvbox.toml`).

## Required tools and font

The configuration starts a login Zsh shell through tmux. Install these tools if they are not already available:

```sh
# Debian / Ubuntu
sudo apt install zsh tmux xdg-utils

# Fedora
sudo dnf install zsh tmux xdg-utils

# Arch Linux
sudo pacman -S zsh tmux xdg-utils

# macOS (Zsh is included with macOS)
brew install tmux
```

On Windows, edit `[terminal.shell]` in `alacritty.toml` to use an installed shell and multiplexer; `/bin/zsh` and `tmux` are Unix paths and are not valid Windows defaults. The `xdg-open` hyperlink command is for Linux. Use `open` on macOS or `cmd /c start ""` on Windows if you want `Ctrl+Shift+O` to open links there.

The configured font family is **JetBrainsMono Nerd Font**. Install it from the [Nerd Fonts JetBrainsMono releases](https://github.com/ryanoasis/nerd-fonts/tree/master/patched-fonts/JetBrainsMono), then restart Alacritty. The default configured size is 13 pt.

## Themes

Four theme files are included in `themes/`:

| Theme | File |
| --- | --- |
| Gruvbox (active) | `themes/gruvbox.toml` |
| Catppuccin | `themes/catppuccin.toml` |
| One Dark | `themes/onedark.toml` |
| Tokyo Night | `themes/tokyonight.toml` |

To switch themes, comment out the current import and uncomment exactly one other theme import in `alacritty.toml`. Configuration changes reload automatically.

## Configuration overview

```text
.
├── README.md
├── alacritty.toml
└── themes
    ├── catppuccin.toml
    ├── gruvbox.toml
    ├── onedark.toml
    └── tokyonight.toml
```

## Keyboard shortcuts

These are the custom shortcuts declared in this configuration. `Ctrl` means Control; `Shift` means Shift. Alacritty also has built-in shortcuts, including platform-specific ones; see the [complete default binding reference](https://alacritty.org/config-alacritty-bindings.html).

| Shortcut | Action |
| --- | --- |
| `Ctrl+Shift+C` | Copy selection |
| `Ctrl+Shift+V` | Paste |
| `Ctrl++` or `Ctrl+=` | Increase font size |
| `Ctrl+-` | Decrease font size |
| `Ctrl+0` | Reset font size |
| `Ctrl+Shift+Enter` | Open a new Alacritty window |
| `Ctrl+Shift+Space` | Toggle Vi mode |
| `Ctrl+Shift+F` | Search forward in scrollback |
| `Ctrl+Shift+B` | Search backward in scrollback |
| `Shift+PageUp` | Scroll up one page |
| `Shift+PageDown` | Scroll down one page |
| `Shift+Home` | Scroll to the top |
| `Shift+End` | Scroll to the bottom |
| `Ctrl+Shift+L` | Clear scrollback history |
| `Ctrl+Shift+O` | Open a detected link (uses `xdg-open` on Linux) |
| Right-click | Paste the primary selection where supported |

### Vi mode

While Vi mode is active, the built-in Vi navigation keys are available. The configured `Ctrl+Shift+Space` binding toggles Vi mode. Refer to the [default binding reference](https://alacritty.org/config-alacritty-bindings.html#vi-mode) for the full Vi-mode key list.

## Configuration details

- Initial window size: 115 columns × 32 lines; padding: 14 px.
- Window opacity: 0.92; decorations are disabled.
- Scrollback: 10,000 lines.
- Cursor: blinking beam; Vi-mode cursor is a block.
- Terminal type: `xterm-256color`.
- Shell command: login Zsh running `tmux attach || tmux`.
- OSC 52 clipboard support is enabled.

Some window and backend options are platform-dependent. Adjust them for your window manager, compositor, shell, and operating system as needed.
