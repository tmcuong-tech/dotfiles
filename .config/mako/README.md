# Mako Configuration

This directory contains the configuration for [Mako](https://mako-project.org/), a lightweight notification daemon for Wayland.

## Directory Structure

```text
.config/mako/
|-- config
`-- README.md
```

- `config` contains the notification appearance and timeout settings.
- `README.md` documents the setup and usage instructions.

## Requirements

- A Wayland compositor
- `mako`, the notification daemon
- `makoctl` for managing notifications from the terminal
- `libnotify` for applications that create desktop notifications
- **JetBrainsMono Nerd Font**, used for notification text
- A notification-compatible application or desktop environment

Optional utility:

- `systemd` or another session service manager, if Mako should start automatically

## Installation

### Arch Linux

```bash
sudo pacman -S mako libnotify
sudo pacman -S ttf-jetbrains-mono-nerd
```

### Fedora

```bash
sudo dnf install mako libnotify
sudo dnf install jetbrains-mono-fonts-all
```

The Fedora package name for the Nerd Font may vary. If JetBrainsMono Nerd Font is unavailable, install the Nerd Font manually or change the `font` value in `config`.

### Ubuntu/Debian

```bash
sudo apt update
sudo apt install mako-notifier libnotify-bin fonts-jetbrains-mono
```

If the distribution package does not provide JetBrainsMono Nerd Font, install it from the Nerd Fonts release page or change the `font` value to an installed font.

### Verify Mako

```bash
mako --version
command -v makoctl
```

## Setup

1. Copy or link this directory to `~/.config/mako`:

```bash
mkdir -p ~/.config
ln -sfn /home/tmcuong/.config/mako ~/.config/mako
```

If the directory is already at `~/.config/mako`, no link is required.

2. Start Mako:

```bash
mako
```

Keep Mako running in the background. Most Wayland desktop environments can start it automatically through their startup applications or systemd user services.

3. Test notification output:

```bash
notify-send "Mako test" "Desktop notifications are working"
```

4. Reload Mako after editing `config`:

```bash
makoctl reload
```

## Configuration

The current configuration is:

```ini
font=JetBrainsMono Nerd Font 11
background-color=#282828
text-color=#ebdbb2
border-color=#fabd2f
border-size=2
border-radius=12
padding=12
margin=10
default-timeout=5000
```

| Option | Value | Description |
|---|---:|---|
| `font` | `JetBrainsMono Nerd Font 11` | Font family and size used by notifications |
| `background-color` | `#282828` | Notification background color |
| `text-color` | `#ebdbb2` | Notification text color |
| `border-color` | `#fabd2f` | Notification border color |
| `border-size` | `2` | Border width in pixels |
| `border-radius` | `12` | Rounded corner radius in pixels |
| `padding` | `12` | Space inside the notification |
| `margin` | `10` | Space outside the notification |
| `default-timeout` | `5000` | Default lifetime in milliseconds (5 seconds) |

After changing the font, verify that it is installed:

```bash
fc-match "JetBrainsMono Nerd Font"
```

## Keymap and Controls

No custom keymap or keyboard shortcut is defined in this Mako configuration.

Manage notifications with `makoctl`:

| Command | Action |
|---|---|
| `makoctl dismiss` | Dismiss the newest notification |
| `makoctl dismiss -a` | Dismiss all notifications |
| `makoctl dismiss -n <id>` | Dismiss the notification with the specified ID |
| `makoctl restore` | Restore the most recently dismissed notification |
| `makoctl reload` | Reload the Mako configuration |
| `makoctl list` | List active notifications |

To use these commands as desktop shortcuts, bind them in your Wayland compositor or keybinding application.

## Troubleshooting

Check whether Mako is running:

```bash
pgrep -a mako
```

Stop and restart Mako:

```bash
makoctl exit
mako
```

View notifications with a test command:

```bash
notify-send "Mako" "Notification test"
```

If no notification appears:

- Confirm that your compositor session uses Wayland.
- Confirm that no other notification daemon is already running.
- Confirm that `mako` and `libnotify` are installed.
- Confirm that the configured font is installed.
