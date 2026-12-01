# Fastfetch Configuration

This directory contains the Fastfetch configuration and image assets:

- `config.jsonc` sets the displayed system information and layout.
- `logo.png` is shown as the logo using Kitty's graphics protocol.
- `ShinyHunters.jpg` is an additional image asset; the current config does not
  reference it.

The output includes the operating system, kernel, package count, shell, window
manager, uptime, CPU, discrete GPU, memory, and root filesystem usage. The
configuration hides integrated GPUs and uses JEDEC units for memory and disk
sizes.

## Requirements

- Fastfetch
- Kitty, to display the configured image logo

The logo uses Kitty's graphics protocol, so it will not render in terminals
that do not support that protocol.

## Installation

Create Fastfetch's configuration directory and link both files. Update the
repository path if it is stored somewhere else:

```sh
mkdir -p ~/.config/fastfetch
ln -s ~/Documents/dotfiles/fastfetch/config.jsonc ~/.config/fastfetch/config.jsonc
ln -s ~/Documents/dotfiles/fastfetch/logo.png ~/.config/fastfetch/logo.png
```

If either destination already exists, back it up or remove it before creating
the link. The logo path in `config.jsonc` expects `~/.config/fastfetch/logo.png`.

Run Fastfetch with:

```sh
fastfetch
```

Edit `config.jsonc` to change the logo, displayed modules, labels, or colors.
