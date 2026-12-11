# Niri Configuration

This directory contains a modular Wayland desktop configuration for
[niri](https://github.com/YaLTeR/niri). The setup uses a tiled layout, a
Gruvbox-inspired focus ring, Waybar, Mako, Rofi, and Fcitx5.

## Directory structure

```text
~/.config/niri/
├── config.kdl          # Main entry point and include list
├── README.md           # This documentation
└── conf.d/
    ├── binds.kdl       # Keyboard, mouse, and media bindings
    ├── input.kdl       # Keyboard, touchpad, mouse, and focus behavior
    ├── layout.kdl      # Gaps, column widths, borders, and shadows
    ├── outputs.kdl     # Monitor configuration
    ├── rules.kdl       # Window rules
    └── startup.kdl     # Processes started with niri
```

`config.kdl` loads the files from `conf.d/` in a fixed order:
startup, input, output, layout, rules, and bindings.

## Requirements

### Core

- Niri
- A Wayland-compatible session manager
- Kitty terminal
- Rofi application launcher
- Waybar status bar
- Mako notification daemon
- Fcitx5 Vietnamese input method
- Polkit GNOME authentication agent
- Xwayland Satellite for X11 application support
- Swayidle for automatic locking and monitor power management
- Awww/Swww for the desktop wallpaper
- Swaybg for the blurred Niri Overview backdrop
- ImageMagick for generating the Overview wallpaper

### Commands used by this configuration

| Program | Purpose |
| --- | --- |
| `kitty` | Terminal |
| `rofi` | Application launcher |
| `swaylock` | Screen lock |
| `waybar` | Status bar |
| `mako` | Notifications |
| `fcitx5` | Input method |
| `xwayland-satellite` | X11 compatibility |
| `swayidle` | Automatic lock, idle monitor power-off, and lock-on-sleep |
| `awww` or `swww` | Desktop wallpaper daemon with transitions |
| `swaybg` | Blurred wallpaper for the Niri Overview mode |
| `magick` (ImageMagick) | Blur the selected wallpaper for the Overview backdrop |
| `wpctl` | PipeWire audio control |
| `brightnessctl` | Backlight control |
| `pavucontrol` | Audio settings |
| `blueman-manager` | Bluetooth settings |
| `nm-connection-editor` | Network settings |

### Arch Linux packages

Install the repository packages:

```sh
sudo pacman -Syu
sudo pacman -S niri kitty rofi waybar mako fcitx5 fcitx5-configtool \
  polkit-gnome xorg-xwayland swaylock swayidle swaybg imagemagick brightnessctl wireplumber \
  pavucontrol blueman network-manager-applet
```

Install `awww` or `swww` through the repositories or AUR. The wallpaper
picker automatically prefers `awww` and falls back to `swww`:

```sh
paru -S awww
# or
paru -S swww
```

`xwayland-satellite` may also be available in an AUR helper:

```sh
paru -S xwayland-satellite
# or
yay -S xwayland-satellite
```

Package availability may differ depending on the Arch repositories and AUR
helper configured on the system.

### Fonts

No font is explicitly configured in these Niri files. Install a terminal font
for Kitty, such as JetBrains Mono Nerd Font or any Nerd Font, and configure it
inside `~/.config/kitty/kitty.conf` if needed.

## Installation

### 1. Install dependencies

Follow the Arch Linux package commands above or install equivalent packages
for your distribution.

### 2. Install the configuration

Back up an existing configuration, then copy this directory:

```sh
mv ~/.config/niri ~/.config/niri.backup 2>/dev/null || true
mkdir -p ~/.config
cp -r /path/to/this/niri ~/.config/niri
```

To use the configuration directly from this location:

```sh
mkdir -p ~/.config/niri
```

No extra build step is required.

### 3. Prepare required directories

The screenshot path is configured under `~/Pictures/Screenshots`:

```sh
mkdir -p ~/Pictures/Screenshots
```

### 4. Enable Fcitx5

Add these environment variables to your session or login environment, such as
`~/.profile`:

```sh
export GTK_IM_MODULE=fcitx
export QT_IM_MODULE=fcitx
export XMODIFIERS=@im=fcitx
export SDL_IM_MODULE=fcitx
```

Log out and start the niri Wayland session again.

### 5. Configure your monitor

The default output is `eDP-1` at scale `1.0`. If this is not your laptop or
monitor name, edit:

```text
~/.config/niri/conf.d/outputs.kdl
```

List connected outputs with:

```sh
niri msg outputs
```

### 6. Wallpaper setup

Create the wallpaper directory and place JPG, JPEG, PNG, WebP, or GIF images inside:

```sh
mkdir -p ~/Pictures/Wallpapers/Wallpapers
```

The startup configuration loads `~/.cache/current_wallpaper` if it exists.
Otherwise, it uses the configured fallback image. The Niri Overview backdrop
uses a blurred copy stored at `~/.cache/overview_wallpaper.png`.

Press `Mod+W` to open `~/.local/bin/wallpaper-picker.sh` through Rofi. The picker:

- searches and previews wallpapers with Rofi
- starts `awww-daemon` or `swww-daemon` automatically
- applies a random wipe, grow, or center transition
- saves the selected image path for startup persistence
- generates a blurred overview wallpaper with ImageMagick
- updates `swaybg` for the Niri Overview mode

The script prefers `awww` and falls back to `swww` if `awww` is unavailable.

### 7. Automatic idle behavior

`startup.kdl` starts `swayidle` with the following idle policy:

- After 5 minutes: lock the session with `swaylock`
- After 10 minutes: turn off niri monitors
- When activity resumes: turn the monitors back on
- Before sleep: lock the session with `swaylock`

Adjust the timeout values in `swayidle -w timeout ...` if needed.

## Display and layout settings

- Outer gaps: 8 px
- Centered focused column: disabled
- Preset column widths: 33.33%, 50%, 66.67%
- Default column width: 50%
- Focus ring: 2 px with a yellow-to-orange active gradient
- Border: disabled
- Shadow: enabled
- Window corner radius: 12 px
- Screenshots are saved to `~/Pictures/Screenshots/Screenshot-YYYY-MM-DD-HH-MM-SS.png`
- Keyboard layout: US
- Touchpad tapping: enabled
- Natural touchpad scrolling: enabled
- Disable touchpad while typing: enabled
- Focus follows mouse: enabled

The following applications open as floating windows:

- `pavucontrol`
- `blueman-manager`
- `nm-connection-editor`

## Keymap

`Mod` is the niri Super/Windows key.

### Applications and session

| Key | Action |
| --- | --- |
| `Mod+Return` | Open Kitty |
| `Mod+D` | Open Rofi in drun mode |
| `Mod+Q` | Close focused window |
| `Mod+Shift+E` | Quit niri |
| `Mod+Escape` | Lock the session with Swaylock |
| `Mod+Shift+/` | Show the niri hotkey overlay |
| `Mod+O` | Toggle overview |
| `Mod+W` | Open the wallpaper picker |

### Focus and movement

| Key | Action |
| --- | --- |
| `Mod+Left` / `Mod+H` | Focus column left |
| `Mod+Right` / `Mod+L` | Focus column right |
| `Mod+Up` / `Mod+K` | Focus window up |
| `Mod+Down` / `Mod+J` | Focus window down |
| `Mod+Home` | Focus first column |
| `Mod+End` | Focus last column |
| `Mod+Shift+Left` / `Mod+Shift+H` | Move column left |
| `Mod+Shift+Right` / `Mod+Shift+L` | Move column right |
| `Mod+Shift+Up` / `Mod+Shift+K` | Move window up |
| `Mod+Shift+Down` / `Mod+Shift+J` | Move window down |

### Workspaces

| Key | Action |
| --- | --- |
| `Mod+PageUp`, `Mod+Ctrl+Up`, `Mod+Ctrl+K` | Focus workspace up |
| `Mod+PageDown`, `Mod+Ctrl+Down`, `Mod+Ctrl+J` | Focus workspace down |
| `Mod+1` through `Mod+9` | Focus workspace 1 through 9 |
| `Mod+Shift+PageUp`, `Mod+Ctrl+Shift+Up`, `Mod+Ctrl+Shift+K` | Move column to workspace up |
| `Mod+Shift+PageDown`, `Mod+Ctrl+Shift+Down`, `Mod+Ctrl+Shift+J` | Move column to workspace down |
| `Mod+Shift+1` through `Mod+Shift+9` | Move column to workspace 1 through 9 |

### Column and window layout

| Key | Action |
| --- | --- |
| `Mod+R` | Cycle preset column width |
| `Mod+Shift+R` | Cycle preset window height |
| `Mod+F` | Maximize column |
| `Mod+Shift+F` | Toggle fullscreen window |
| `Mod+C` | Center column |
| `Mod+[` | Consume or expel window left |
| `Mod+]` | Consume or expel window right |
| `Mod+V` | Toggle floating and tiling mode |
| `Mod+Shift+V` | Switch focus between floating and tiling windows |

### Mouse and scrolling

| Key | Action |
| --- | --- |
| `Mod+MouseWheelDown` | Focus workspace down |
| `Mod+MouseWheelUp` | Focus workspace up |
| `Mod+Shift+MouseWheelDown` | Focus column right |
| `Mod+Shift+MouseWheelUp` | Focus column left |

### Screenshots and hardware controls

| Key | Action |
| --- | --- |
| `Print` | Take screenshot |
| `Ctrl+Print` | Screenshot the current screen |
| `Alt+Print` | Screenshot the focused window |
| `XF86AudioRaiseVolume` | Increase volume 5% |
| `XF86AudioLowerVolume` | Decrease volume 5% |
| `XF86AudioMute` | Toggle audio mute |
| `XF86MonBrightnessUp` | Increase brightness 5% |
| `XF86MonBrightnessDown` | Decrease brightness 5% |

## Running and updating

Start niri from a display manager or from a TTY:

```sh
niri
```

Validate the configuration:

```sh
niri validate -c ~/.config/niri/config.kdl
```

Reload the configuration:

```sh
niri msg action load-config-file
```
