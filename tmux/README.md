# tmux Configuration

This configuration targets Linux. Install tmux 3.2 or newer, Bash, and Git.
The Catppuccin tmux plugin requires tmux 3.2 or newer. A Nerd Font is optional
but recommended for all plugin symbols.

## Installation

1. Place this repository at `~/.tmux`.
2. Make tmux load the repository configuration by adding this line to
   `~/.tmux.conf`:

   ```tmux
   source-file ~/.tmux/.tmux.conf
   ```

   If `~/.tmux.conf` does not exist, create it with that line.
3. If TPM is not already installed at `~/.tmux/plugins/tpm`, install it with:

   ```sh
   git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
   ```

4. Start tmux. Install the plugins listed in `.tmux.conf` by pressing `C-s`,
   then `I` (uppercase i).

The config uses the `tmux-256color` terminal entry. If a pane reports that the
terminal type is unknown, install the distribution's ncurses terminfo package
on that machine.

## Key Bindings

The tmux prefix is `C-s` (Ctrl+S). Press the prefix, then the key shown below.

| Keys | Action |
| --- | --- |
| `C-s`, then `r` | Reload `~/.tmux.conf` |
| `C-s`, then `I` | Install TPM plugins |
| `C-s`, then `U` | Update TPM plugins |
| `C-s`, then `c` | Create a new window |
| `C-s`, then `,` | Rename the current window |
| `C-s`, then `"` | Split the pane top/bottom |
| `C-s`, then `%` | Split the pane left/right |
| `C-s`, then `h/j/k/l` | Move to the left/down/up/right pane |
| `C-s`, then `d` | Detach from the session; it keeps running in the background |

Mouse support is enabled. Copy and scroll mode use vi-style navigation keys.
