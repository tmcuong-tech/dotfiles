# swaylock Configuration

A `swaylock-effects` configuration with a screenshot background, blur and vignette
effects, a clock, and a Gruvbox-inspired unlock indicator.

## Directory Structure

```text
~/.config/swaylock/
├── config
└── README.md
```

- `config` contains the lock-screen appearance and behavior.
- `README.md` documents setup and usage.

## Requirements

- Arch Linux or another Linux distribution with Wayland support
- A PAM-enabled Wayland session
- `swaylock-effects` 1.7 or newer
- `grim` for compositor screenshot capture
- `ttf-jetbrains-mono-nerd` for the configured font
- A compatible Wayland compositor, such as Sway or Hyprland
- `swayidle` or another idle daemon for automatic locking (optional)

The configuration relies on `swaylock-effects`; the standard `swaylock` package
does not provide all of the `effect-*` options.

## Installation

### Arch Linux

Install `swaylock-effects` and the Nerd Font from the configured repositories or
an AUR helper:

```bash
sudo pacman -S grim
sudo pacman -S ttf-jetbrains-mono-nerd
yay -S swaylock-effects
```

If `yay` is unavailable, an alternative AUR helper may be used. The package can
also be built manually according to the AUR instructions.

### Verify the Installation

```bash
swaylock --version
fc-match "JetBrainsMono Nerd Font"
```

## Setup

Create the configuration directory if needed:

```bash
mkdir -p ~/.config/swaylock
```

Place `config` in `~/.config/swaylock/config`, then test the lock screen:

```bash
swaylock -C ~/.config/swaylock/config
```

To lock the current session using the default configuration location:

```bash
swaylock
```

For a shorter fade-in or less blur, edit the values in `config`:

```ini
fade-in=0.2
effect-blur=7x5
effect-vignette=0.5:0.5
```

No manual font configuration is required after installing
`ttf-jetbrains-mono-nerd`.

## Automatic Locking

Example for Sway using `swayidle`:

```bash
exec swayidle -w \
  timeout 300 'swaylock -f' \
  before-sleep 'swaylock -f'
```

Add the command to `~/.config/sway/config`. Adjust `300` to change the idle time
before locking, in seconds.

Example for Hyprland:

```bash
exec-once = swayidle -w timeout 300 'swaylock -f' before-sleep 'swaylock -f'
```

Add that line to `~/.config/hypr/hyprland.conf`.

## Keyboard and Unlock Controls

This configuration does not define custom key bindings. Normal swaylock controls
are:

| Key | Action |
| --- | --- |
| Character keys | Enter the password |
| `Enter` | Submit the password |
| `Backspace` | Delete the previous character |
| `Escape` | Dismiss or clear the password input, depending on swaylock behavior |

The indicator colors represent different states:

| Color | State |
| --- | --- |
| Yellow (`fabd2f`) | Idle ring |
| Blue (`83a598`) | Password verification |
| Orange (`fe8019`) | Password cleared/key highlight |
| Red (`fb4934`) | Wrong password/backspace highlight |

> Note: The idle ring color in the table is `fabd2f`; the table above uses
> hexadecimal notation consistently with the configuration.

## Configuration Summary

- Captures and blurs the current screen.
- Uses a 7x5 blur radius and a 0.5 vignette.
- Fades in for 0.2 seconds.
- Uses a 100-pixel indicator radius and an 8-pixel indicator thickness.
- Uses JetBrainsMono Nerd Font.
- Applies the Gruvbox Dark palette to the indicator and text.
