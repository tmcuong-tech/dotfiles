# Kitty

This directory contains the Kitty configuration in `kitty.conf`. It uses the
Catppuccin Mocha color palette, JetBrainsMono Nerd Font, and a powerline tab bar
at the bottom of the window. It also enables a cursor trail, copies selected
text automatically, and keeps up to 10,000 lines of scrollback.

## Requirements

- Kitty
- JetBrainsMono Nerd Font installed on the system
- A Linux Wayland session; the configuration selects Wayland explicitly

## Installation

From the dotfiles repository root, create Kitty's configuration directory and
link the config file:

```sh
mkdir -p ~/.config/kitty
ln -s "$PWD/.config/kitty/kitty.conf" ~/.config/kitty/kitty.conf
```

If `~/.config/kitty/kitty.conf` already exists, back it up or remove it before
creating the symlink. Restart Kitty or press `Ctrl+Shift+F5` to reload the
configuration.

## Keybindings

| Keys | Action |
| --- | --- |
| `Ctrl+Shift+F5` | Reload the configuration |
| `Ctrl+=` | Increase the font size by 1 point in all Kitty windows |
| `Ctrl+-` | Decrease the font size by 1 point in all Kitty windows |
| `Ctrl+0` | Reset the font size |

Edit `kitty.conf` to change the font, font size, background opacity, colors, or
other settings.
