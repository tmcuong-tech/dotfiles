# Niri + Quickshell Configuration

A Wayland desktop configuration using **niri** as the compositor and
**Quickshell** for the bar, launcher, lock screen, notifications, power menu,
and wallpaper picker. Wallpapers use **awww** (or **swww**), and Vietnamese
input uses **fcitx5**.

## Structure

```text
~/.config/niri/
├── config.kdl          # Entry point and include list
├── README.md
└── conf.d/
    ├── binds.kdl       # Keyboard, mouse, and media-key bindings
    ├── input.kdl       # Keyboard, touchpad, mouse, and focus-follows-mouse
    ├── layout.kdl      # Gaps, column presets, border, and shadow (focus ring off)
    ├── outputs.kdl     # Notes only; niri detects outputs automatically
    ├── rules.kdl       # Window and layer rules
    └── startup.kdl     # Startup processes (optional commands are guarded)

~/.config/quickshell/
├── shell.qml           # ShellRoot, IPC handlers, and window control
├── Bar.qml             # Status bar
├── Launcher.qml        # Application launcher
├── Lockscreen.qml      # PAM lock screen
├── Notifications.qml   # Notification overlay
├── PowerMenu.qml       # Power menu
├── WallpaperPicker.qml # Wallpaper picker
├── Pill.qml            # Bar pill component
├── SystemStats.qml     # System information
├── Theme.qml           # Colors, fonts, and icons
├── Tooltip.qml         # Tooltips and calendar
├── bin/                # Wallpaper, status, and workspace helper scripts
└── qmldir              # Quickshell component declarations
```

`config.kdl` loads `conf.d/` in this order: startup, input, outputs, layout,
rules, and binds.

## Requirements

### Core

- Niri (26.04 or later recommended; niri 26.04 starts `xwayland-satellite`
  automatically for X11 applications)
- Quickshell, providing the `qs` binary (tested with Quickshell 0.3.2)
- `alacritty`
- `awww` + `awww-daemon`, or `swww` + `swww-daemon`
- `wpctl`/PipeWire + WirePlumber
- `brightnessctl`
- `nmcli` (NetworkManager) and/or `bluetoothctl` (BlueZ)
- `fcitx5` (for Vietnamese input; optional if you only use English)
- A Polkit authentication agent (for example, `polkit-gnome`)
- `swayidle` (optional; for idle handling, locking, and turning off displays)
- `rofi` (used only for the calendar from the bar clock; optional)
- `pavucontrol`, `blueman-manager`, and `nm-connection-editor` (optional,
  for opening settings)
- ImageMagick (`magick`/`convert`) — optional, for creating a blurred overview
  background
- **Nerd Font** (for example, `JetBrainsMono Nerd Font`) — required to display
  icons

> If `mako`, `dunst`, or `swaync` is running, Quickshell cannot register its
> notification server because another daemon already owns the D-Bus service.
> Disable the daemon you do not use, or choose one notification system.

### Arch Linux packages

```sh
sudo pacman -Syu
sudo pacman -S niri quickshell alacritty aww fcitx5 fcitx5-configtool \
  polkit-gnome swayidle brightnessctl wireplumber pavucontrol blueman \
  network-manager-applet rofi imagemagick
```

- `awww` may be available in the distribution repositories or the AUR,
  depending on the distribution version.
- `quickshell` is the package that provides `qs`; package names may differ on
  other distributions.
- On older niri versions (before 26.04), install `xwayland-satellite` if X11
  applications do not work, then uncomment the corresponding line in
  `startup.kdl`.
- `xwayland-satellite` does not need to be declared in `startup.kdl` with niri
  26.04, because niri starts it automatically.

### Icon font

The configuration uses `JetBrainsMono Nerd Font` (or a compatible Nerd Font)
for all icons. Without it, icons may appear as missing-glyph boxes. Install a
Nerd Font and make sure the font family is available (check with
`fc-list | grep -i "nerd"`).

## Installation

1. Install the dependencies listed above.
2. Back up the existing configurations, then copy these files:

```sh
mv ~/.config/niri ~/.config/niri.backup 2>/dev/null || true
mv ~/.config/quickshell ~/.config/quickshell.backup 2>/dev/null || true
cp -r /path/to/this/niri ~/.config/niri
cp -r /path/to/this/quickshell ~/.config/quickshell
```

3. Keep the `qmldir` file in `~/.config/quickshell`. It lists the components
   (`Bar`, `Notifications`, `Launcher`, `Lockscreen`, `PowerMenu`, `Pill`, and
   `WallpaperPicker`) so Quickshell can identify them correctly, including
   when started with `qs -p /path/to/config`.
4. Start niri from your display manager or a TTY:

```sh
niri
```

No build step is required.

## Main configuration

### Displays

`outputs.kdl` intentionally does **not** hard-code `eDP-1`; niri detects all
outputs automatically. This keeps the configuration usable on laptops,
desktops, and multi-monitor systems.

To set a scale or position for a specific output, find its actual connector
name with:

```sh
niri msg outputs
```

Then add a block for that connector (for example,
`output "DP-1" { scale 1.0; }`). Do not copy an `eDP-1` block to another
machine unless it has that connector.

### Keyboard and input

`input.kdl` currently uses `xkb.layout "us"`. Change it to suit your machine
(for example, `"us,vi"` or another layout you use). Vietnamese input through
fcitx5 requires configuring its engines and inputs. If applications do not
accept input, set these environment variables for the session:

```sh
export GTK_IM_MODULE=fcitx
export QT_IM_MODULE=fcitx
export XMODIFIERS=@im=fcitx
export SDL_IM_MODULE=fcitx
```

### Wallpapers

- `WallpaperPicker.qml` searches these directories in order:
  `~/Pictures/Wallpapers/Wallpapers`, `~/Pictures/Wallpapers`,
  `~/Pictures`, and `~/Wallpapers`.
- `startup.kdl` uses `~/.cache/current_wallpaper` if that file still exists;
  otherwise, it selects the first image found in the directories above. No
  user-specific `/home/<name>/...` path is hard-coded.
- `awww` is preferred, with `swww` as a fallback. `magick` or `convert` is
  needed to create a blurred overview background; that step is skipped if
  neither is installed.

### Idle and locking

`startup.kdl` runs `swayidle` if it is installed:

- After 5 minutes: lock using Quickshell (`qs ipc call lock activate`)
- After 10 minutes: turn off the displays through niri
- On activity: turn the displays back on
- Before sleep: lock

The timeouts can be changed in `startup.kdl`.

### Fonts and icons

The bar, launcher, and lock screen use `JetBrainsMono Nerd Font`. Icons use
Nerd Font Private Use Area codepoints. Check for the font with:

```sh
fc-list | grep -i "JetBrainsMono Nerd Font"
```

## Bar layout and behavior

- The bar sits at the top and uses the `Overlay` layer so the wallpaper/awww
  does not cover it.
- Left group: launcher icon (opens/closes the Quickshell launcher) and Niri
  workspaces.
- Center: clock/date; clicking opens the calendar with rofi.
- Right group: CPU, memory, brightness, volume, network, Bluetooth, battery,
  and power button.
- The power button opens the **Quickshell PowerMenu** (not rofi).
- Click or scroll the brightness pill to adjust brightness. Click the volume
  pill to open `pavucontrol`, right-click to toggle mute, or scroll to adjust
  volume. Click the network or Bluetooth pill to open the corresponding
  settings tool.
- Click a workspace to focus it; `niri msg` is called directly.

## Key bindings

`Mod` is the Super/Windows key.

### Applications and session

| Key | Action |
| --- | --- |
| `Mod+Return` | Open alacritty |
| `Mod+D` | Toggle the Quickshell launcher |
| `Mod+Q` | Close the focused window |
| `Mod+Shift+E` | Exit niri |
| `Mod+Escape` | Lock the screen using Quickshell |
| `Mod+Shift+P` | Toggle the Quickshell power menu |
| `Mod+Shift+/` | Show the hotkey overlay |
| `Mod+O` | Toggle the overview |
| `Mod+W` | Toggle the wallpaper picker |

### Focus and window movement

| Key | Action |
| --- | --- |
| `Mod+Left` / `Mod+H` | Focus the column to the left |
| `Mod+Right` / `Mod+L` | Focus the column to the right |
| `Mod+Up` / `Mod+K` | Focus the window above |
| `Mod+Down` / `Mod+J` | Focus the window below |
| `Mod+Home` / `Mod+End` | Focus the first / last column |
| `Mod+Shift+Left` / `Mod+Shift+H` | Move the column to the left |
| `Mod+Shift+Right` / `Mod+Shift+L` | Move the column to the right |
| `Mod+Shift+Up` / `Mod+Shift+K` | Move the window up |
| `Mod+Shift+Down` / `Mod+Shift+J` | Move the window down |

### Workspaces

| Key | Action |
| --- | --- |
| `Mod+PageUp`, `Mod+Ctrl+Up`, `Mod+Ctrl+K` | Focus the workspace above |
| `Mod+PageDown`, `Mod+Ctrl+Down`, `Mod+Ctrl+J` | Focus the workspace below |
| `Mod+1`..`Mod+9` | Focus workspace 1..9 |
| `Mod+Shift+PageUp`, `Mod+Ctrl+Shift+Up`, `Mod+Ctrl+Shift+K` | Move the column to the workspace above |
| `Mod+Shift+PageDown`, `Mod+Ctrl+Shift+Down`, `Mod+Ctrl+Shift+J` | Move the column to the workspace below |
| `Mod+Shift+1`..`Mod+Shift+9` | Move the column to workspace 1..9 |

### Layout

| Key | Action |
| --- | --- |
| `Mod+R` | Cycle through column width presets |
| `Mod+Shift+R` | Cycle through window height presets |
| `Mod+F` | Maximize the column |
| `Mod+Shift+F` | Fullscreen the window |
| `Mod+C` | Center the column |
| `Mod+[` / `Mod+]` | Consume/expel the window on the left/right |
| `Mod+V` | Toggle floating/tiling |
| `Mod+Shift+V` | Switch focus between floating and tiling |

### Mouse, media, and screenshots

| Key | Action |
| --- | --- |
| `Mod+WheelDown/Up` | Focus the workspace below/above |
| `Mod+Shift+WheelDown/Up` | Focus the column to the right/left |
| `Print` / `Ctrl+Print` / `Alt+Print` | Screenshot all screens / focused screen / focused window |
| `XF86Audio*`, `XF86MonBrightness*` | Adjust volume / brightness (available while locked) |

## Running and reloading the configuration

```sh
niri validate -c ~/.config/niri/config.kdl
niri msg action load-config-file
```

Quickshell logs are available in the foreground when running `qs`, or in
`/run/user/$UID/quickshell/by-id/*/log.qslog`. If the bar does not appear,
check that:

- `qs` is running and has no configuration-loading errors.
- `qmldir` includes the required components.
- No other notification daemon owns `org.freedesktop.Notifications`.
- The Nerd Font is installed (missing icon glyphs do not hide the bar, but can
  help with troubleshooting).

## Testing

```sh
niri validate -c ~/.config/niri/config.kdl
qs list
qs log --tail 100
```

`niri validate` checks the Niri configuration. For Quickshell, use `qs list` to
confirm that the shell is running and `qs log` to check for startup/runtime
errors. The log may report that the notification server could not be
registered if another daemon owns `org.freedesktop.Notifications`; in that
case, choose one of the two notification systems.

Live tests can be run manually on a system where niri and Wayland are already
running:

```sh
qs ipc call launcher toggle
qs ipc call power toggle
qs ipc call wallpaper toggle
qs ipc call lock activate
```

Unlocking is only available through PAM on the lock screen; there is no IPC
command that bypasses authentication. Only test `lock activate` when you are
ready to enter your password to unlock.

## Using this configuration on multiple machines

The configuration is designed to avoid machine-specific assumptions:

- No output is hard-coded; niri detects displays automatically.
- No `/home/<user>` path is hard-coded; wallpapers use `$HOME` and common
  directories.
- Optional commands (`fcitx5`, Polkit, `awww-daemon`, `swayidle`, and
  `swaybg`) are guarded, so missing commands do not prevent niri from starting.
- Niri 26.04 manages `xwayland-satellite` automatically; older niri versions
  may require uncommenting the corresponding line in `startup.kdl`.
- Niri, Quickshell, alacritty, aww/swww, and a Nerd Font are still required.
  `wpctl`/PipeWire, `brightnessctl`, and `nmcli`/`bluetoothctl` are needed for
  their respective features. Change the keyboard layout in `input.kdl` for
  each machine as needed.
- If `rofi` is not installed, clicking the clock will fail; install `rofi` or
  update the clock click behavior in `Bar.qml`.

When copying the configuration to another machine, preserve the `conf.d/`
structure and `qmldir`, then run `niri validate` and check the Quickshell logs
before logging in.
