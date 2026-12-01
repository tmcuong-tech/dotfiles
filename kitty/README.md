# Kitty Configuration

This directory contains the Kitty terminal configuration in `kitty.conf`.
It uses the Catppuccin Mocha color palette, a JetBrainsMono Nerd Font, a
slanted powerline tab bar, and a short cursor trail.

## Requirements

- Kitty
- JetBrainsMono Nerd Font installed on the system
- A Linux Wayland session (the config selects Wayland explicitly)

## Installation

Make Kitty's configuration directory and link the config file from this
repository. Update the repository path if it is stored somewhere else:

```sh
mkdir -p ~/.config/kitty
ln -s ~/Documents/dotfiles/kitty/kitty.conf ~/.config/kitty/kitty.conf
```

If `~/.config/kitty/kitty.conf` already exists, back it up or remove it before
creating the link. Restart Kitty or press `Ctrl+Shift+F5` to reload the config.

## Useful key bindings

| Keys | Action |
| --- | --- |
| `Ctrl+Shift+F5` | Reload the configuration |
| `Ctrl+=` | Increase font size |
| `Ctrl+-` | Decrease font size |
| `Ctrl+0` | Reset font size |

Font size changes apply to all Kitty windows. The configuration also enables
copy-on-select, provides 10,000 lines of scrollback, and places the tab bar at
the bottom of the window.
