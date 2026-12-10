# Rofi Configuration

This directory contains a lightweight Rofi configuration with a Gruvbox Dark
theme. It provides application, command, and window launchers with Nerd Font
icons and the Papirus icon theme.

## Directory Structure

```text
rofi/
├── config.rasi          # Main Rofi configuration
├── gruvbox-dark.rasi    # Gruvbox Dark visual theme
└── README.md            # Setup and usage documentation
```

This directory should be placed at:

```text
~/.config/rofi/
```

## Features

- Three launcher modes: applications (`drun`), commands (`run`), and open
  windows (`window`)
- Application icons enabled with the `Papirus-Dark` icon theme
- JetBrainsMono Nerd Font for labels and icons
- Gruvbox Dark colors with a yellow accent
- 480 px launcher window with a 16 px corner radius
- Seven visible rows and no scrollbar
- Vietnamese search placeholder text

## Requirements

### Required

- Rofi 1.7 or newer
- A desktop environment or window manager
- A font with Nerd Font glyph support
- An icon theme containing application icons

### Recommended Packages

#### Arch Linux

```bash
sudo pacman -S rofi papirus-icon-theme
```

#### Debian / Ubuntu

```bash
sudo apt update
sudo apt install rofi
```

Install the Papirus icon theme when available:

```bash
sudo apt install papirus-icon-theme
```

#### Fedora

```bash
sudo dnf install rofi papirus-icon-theme
```

The package names may differ slightly by distribution.

### JetBrainsMono Nerd Font

The current theme expects `JetBrainsMono Nerd Font`.

#### Arch Linux

```bash
sudo pacman -S ttf-jetbrains-mono-nerd
```

#### Debian / Ubuntu

Download and install the Nerd Font manually:

```bash
mkdir -p ~/.local/share/fonts
curl -fL \
  https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip \
  -o /tmp/JetBrainsMono.zip
unzip -o /tmp/JetBrainsMono.zip -d ~/.local/share/fonts/JetBrainsMono
fc-cache -fv
rm -f /tmp/JetBrainsMono.zip
```

#### Fedora

```bash
sudo dnf install jetbrains-mono-fonts-all
```

Verify that Fontconfig recognizes the font:

```bash
fc-match "JetBrainsMono Nerd Font"
```

### Optional

- `tumbler`, `gnome-tweaks`, or your desktop's icon settings package for icon
  theme management
- A desktop shortcut or window-manager key binding for launching Rofi

## Installation

1. Install Rofi, the JetBrainsMono Nerd Font, and Papirus-Dark.
2. Back up your existing Rofi configuration:

```bash
mv ~/.config/rofi ~/.config/rofi.backup 2>/dev/null || true
mkdir -p ~/.config/rofi
```

3. Copy `config.rasi` and `gruvbox-dark.rasi` into `~/.config/rofi/`.

If this directory is already the desired configuration location, no copy is
needed. Otherwise:

```bash
cp config.rasi gruvbox-dark.rasi ~/.config/rofi/
```

4. Test the configuration:

```bash
rofi -show drun
```

## Setup

The main configuration is in `config.rasi`:

```text
modi: "drun,run,window"
show-icons: true
icon-theme: "Papirus-Dark"
font: "JetBrainsMono Nerd Font 12"
```

The theme is loaded with:

```text
@theme "gruvbox-dark"
```

### Start Rofi

Launch the application menu:

```bash
rofi -show drun
```

Launch command mode:

```bash
rofi -show run
```

Show open windows:

```bash
rofi -show window
```

### Window-Manager Keybindings

Bind these commands to your preferred shortcuts.

#### i3 / Sway

Add to `~/.config/i3/config` or `~/.config/sway/config`:

```text
bindsym $mod+d exec rofi -show drun
bindsym $mod+r exec rofi -show run
bindsym $mod+Tab exec rofi -show window
```

Reload i3 or Sway after changing the configuration.

#### KDE

Create a custom shortcut in **System Settings > Shortcuts** and set its action
to one of the Rofi commands above.

#### GNOME

Open **Settings > Keyboard > View and Customize Shortcuts > Custom Shortcuts**
and create entries for the Rofi commands.

## Default Keybindings

The keybindings below are Rofi defaults and are not overridden by this
configuration:

| Action | Key |
|---|---|
| Move through entries | Up / Down arrows |
| Select an entry | Enter |
| Cancel and close Rofi | Escape |
| Page up | Page Up |
| Page down | Page Down |
| Move to the first entry | Home |
| Move to the last entry | End |

Rofi may use additional default bindings depending on the installed version.

## Customization

### Change the Font

Update the `font` value in `config.rasi` and `prompt` in
`gruvbox-dark.rasi`:

```text
font: "Your Nerd Font 12";
```

### Change the Icon Theme

Replace `Papirus-Dark` in `config.rasi` with an installed icon theme:

```text
icon-theme: "Your-Icon-Theme";
```

List available icon themes:

```bash
find /usr/share/icons ~/.local/share/icons -mindepth 1 -maxdepth 1 -type d \
  -printf '%f\n' 2>/dev/null | sort -u
```

### Change Theme Colors

Edit the color variables at the top of `gruvbox-dark.rasi`:

```text
bg:
bg-alt:
fg:
fg-alt:
accent:
orange:
```

### Change Window Size

Update `width` and `lines` in `gruvbox-dark.rasi`:

```text
width: 480px;
lines: 7;
```

## Troubleshooting

### Rofi cannot find the theme

Run Rofi from a terminal to display errors:

```bash
rofi -show drun
```

Confirm that both files are inside `~/.config/rofi/`:

```bash
ls -la ~/.config/rofi
```

### Icons are missing

1. Confirm that Papirus-Dark is installed.
2. Confirm that `icon-theme: "Papirus-Dark";` is correct.
3. Restart Rofi and reload your desktop or window manager.

### Font or icons do not render

1. Install JetBrainsMono Nerd Font.
2. Refresh Fontconfig:

```bash
fc-cache -fv
```

3. Confirm that Fontconfig recognizes the font:

```bash
fc-match "JetBrainsMono Nerd Font"
```
