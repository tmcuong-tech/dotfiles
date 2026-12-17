# Hyprland and Quickshell Dotfiles

This directory contains a Hyprland configuration written in Lua and a Quickshell desktop bar. The main Hyprland entry point is `hyprland.lua`; this setup does not use `hyprland.conf`.

The Hyprland modules and keybindings require Hyprland 0.55 or newer with Lua configuration support. The shell's workspace helper also supports Niri and Sway, but the compositor configuration and keymaps in this directory are for Hyprland.

## Directory Layout

```text
hypr/
├── hyprland.lua                 # Hyprland Lua entry point and module load order
├── README.md                    # This guide
├── modules/
│   ├── animations.lua           # Animation curves and transitions
│   ├── appearance.lua           # Gaps, borders, shadows, blur, opacity
│   ├── autostart.lua            # Starts Quickshell at Hyprland startup
│   ├── env.lua                  # PATH and cursor environment variables
│   ├── hyprlock.conf            # Active Hyprlock screen layout
│   ├── hyprlock.lua             # Legacy Hyprlock command generator
│   ├── input.lua                # Keyboard/touchpad settings and gesture
│   ├── keybinds.lua             # Keyboard, mouse, audio, and media bindings
│   ├── layouts.lua              # Dwindle, master, and scrolling layout options
│   ├── monitors.lua             # Preferred modes and automatic monitor layout
│   ├── misc.lua                 # Miscellaneous Hyprland options
│   ├── permissions.lua          # Optional Hyprland permission rules
│   ├── programs.lua             # Terminal, file manager, and app-menu fallbacks
│   ├── rules.lua                # Window rules
│   └── theme.lua                # Hyprland border colors
└── qml/
    ├── shell.qml                # Quickshell root and IPC handlers
    ├── Bar.qml                  # Top bar, workspace buttons, and indicators
    ├── Launcher.qml             # Desktop application launcher
    ├── Notifications.qml        # Notification server and notification cards
    ├── PowerMenu.qml            # Lock, suspend, reboot, shutdown, logout
    ├── WallpaperPicker.qml      # Wallpaper browser and picker
    ├── SystemStats.qml          # Workspace actions and system indicators
    ├── Theme.qml                # Shell colors, launch helpers, and icons
    ├── Pill.qml                 # Reusable clickable bar item
    ├── Tooltip.qml              # Indicator tooltips and calendar
    ├── qmldir                   # Local QML module declaration
    └── bin/
        ├── sys-stats            # CPU, memory, brightness, network, Bluetooth JSON
        ├── workspaces           # Workspace list/focus helper
        └── set-wallpaper        # Wallpaper daemon and cache helper
```

`modules/hyprlock.conf` is for Hyprlock only. The keybind and power menu use that file directly. `modules/hyprlock.lua` is retained as a legacy helper and is not required by the active keybinds.

## Requirements

### Required for this Hyprland setup

- Linux with a working Wayland session and a GPU driver supported by Hyprland.
- Hyprland 0.55+ with Lua config support. This directory is loaded as `hyprland.lua`.
- Quickshell 0.3.0+ with the Wayland, Hyprland IPC, Notifications, PipeWire, and UPower modules. Its Qt installation must include QtQuick Controls, QtQuick Layouts, and `Qt.labs.folderlistmodel`.
- JetBrainsMono Nerd Font for the bar's icons and typography, and Noto Sans for the lock screen.
- A session D-Bus, systemd or elogind, and a working PipeWire/WirePlumber audio session.
- `python` for the Hyprland workspace list helper. `hyprctl` is included with Hyprland.
- `hyprlock` and the system PAM service named `login` for the lock action.
- Base tools used by the scripts: `sh`, `awk`, `grep`, `find`, `ip`, `free`, `ps`, `pkill`, `date`, and `xdg-open`.
- `grim`, `slurp`, and `wl-copy` for the screenshot keybinding.
- No other notification daemon should own or auto-activate `org.freedesktop.Notifications` while Quickshell's notification server is enabled.

### Arch Linux: core install

Use a full system upgrade before installing or rebuilding Qt applications. Arch does not support partial upgrades.

```sh
sudo pacman -Syu
sudo pacman -S --needed \
  hyprland hyprlock quickshell \
  ttf-jetbrains-mono-nerd noto-fonts \
  pipewire pipewire-audio pipewire-pulse wireplumber \
  upower python iproute2 procps-ng findutils coreutils gawk grep xdg-utils fontconfig \
  grim slurp wl-clipboard playerctl
```

`quickshell` depends on Qt 6 packages and provides the QML modules used by this shell. Keep Qt and Quickshell upgraded together; the shell may need rebuilding if Qt was upgraded independently.

### Arch Linux: full-feature bar and common applications

Install the optional tools for the features you want. The following set enables the brightness, network, Bluetooth, audio mixer, wallpaper, and common launcher controls:

```sh
sudo pacman -S --needed \
  brightnessctl networkmanager bluez bluez-utils \
  networkmanager-dmenu nm-connection-editor rofi blueman \
  pavucontrol btop hyprlauncher kitty dolphin \
  awww imagemagick swaybg
```

The keybinding fallback lists below let you install different applications instead of `kitty`, `dolphin`, and `hyprlauncher`. If you do not need wallpaper transitions, omit `awww`; if you do not use Niri's overview wallpaper, omit `swaybg` and `imagemagick`.

On current Arch, `awww` is the packaged successor to `swww` and provides the same `swww` compatibility name. The helper tries `awww` first and `swww` second. Other distributions may still package `swww` under its original name.

### Services

Enable only the services for the networking and hardware stacks you use:

```sh
sudo systemctl enable --now NetworkManager.service
sudo systemctl enable --now bluetooth.service
sudo systemctl enable --now upower.service
```

Do not enable NetworkManager if another network service manages the machine. PipeWire and WirePlumber are normally started by the user session; check `wpctl status` rather than enabling a second audio stack.

If another notification daemon is installed, disable its user service and remove any compositor autostart entry for it. For example:

```sh
systemctl --user disable --now mako.service
```

Use the matching service name for `dunst`, `swaync`, or another notification daemon if present.

### Optional packages by feature

Missing optional packages disable only the feature that uses them.

| Feature | Commands tried by this config | Arch packages |
| --- | --- | --- |
| Brightness indicator/control | `brightnessctl`; sysfs fallback for indicator only | `brightnessctl` |
| Network indicator | `nmcli`, `ip`, sysfs fallback | `networkmanager`, `iproute2` |
| Network menu | `networkmanager_dmenu`, `nm-connection-editor`, `nmtui` in a terminal | `networkmanager-dmenu`, `nm-connection-editor`, `networkmanager`; `rofi` is an optional menu backend |
| Bluetooth indicator | `bluetoothctl` | `bluez`, `bluez-utils` |
| Bluetooth manager | `blueman-manager`, `overskride` | `blueman`; `overskride` if packaged by your distro |
| Audio mixer | `pavucontrol`, `pwvucontrol`, `helvum` | `pavucontrol`, `helvum`; `pwvucontrol` if packaged by your distro |
| Wallpaper daemon | `awww`, then `swww` | `awww` on current Arch |
| Blurred Niri overview background | `magick` or `convert`; display helper `swaybg` | `imagemagick`, `swaybg` |
| System monitor | `btop`, `htop`, then `top` | `btop`, `htop`; `top` is in `procps-ng` |
| Terminal for keybind | `$TERMINAL`, then `kitty`, `foot`, `alacritty`, `wezterm`, `ghostty`, `konsole`, `gnome-terminal`, `xterm` | Install one, e.g. `kitty` |
| File manager for keybind | `$FILE_MANAGER`, then `dolphin`, `thunar`, `nautilus`, `nemo`, `pcmanfm`, `xdg-open` | Install one, e.g. `dolphin` |
| External app menu (`SUPER+R`) | `$APP_LAUNCHER`, then `hyprlauncher`, `wofi`, `rofi`, `fuzzel` | Install one, e.g. `hyprlauncher` |
| Media keybindings | `playerctl` | `playerctl` |

The bar's own launcher is implemented in Quickshell and does not need an external launcher. `SUPER+R` uses the external menu fallback above.

### Other distributions

Install the equivalent packages from the distribution's repositories. Package names differ. Ensure the Quickshell package includes the modules listed above, and use a Quickshell build compatible with the installed Qt 6 version. The core runtime commands are `hyprland`, `hyprlock`, `quickshell`, `python3`, `ip`, `grim`, `slurp`, `wl-copy`, and `wpctl`.

## Setup

1. Place this directory at `${XDG_CONFIG_HOME:-$HOME/.config}/hypr`. Keep `hyprland.lua` at the directory root and preserve the `modules/` and `qml/` subdirectories.
2. Ensure the helper scripts are executable:

   ```sh
   chmod +x "${XDG_CONFIG_HOME:-$HOME/.config}/hypr/qml/bin/"*
   ```

3. Confirm the font is installed:

   ```sh
   fc-match "JetBrainsMono Nerd Font"
   fc-match "Noto Sans"
   ```

4. Put wallpapers in `~/Pictures/Wallpapers`. The picker also checks the XDG Pictures directory, `~/Wallpapers`, and `/usr/share/backgrounds`.
5. Start or reload Hyprland with Lua configuration enabled. Check for config errors from a terminal inside the Hyprland session:

   ```sh
   hyprctl configerrors
   ```

6. The `hyprland.start` event starts Quickshell automatically when `quickshell` is in `PATH`. To launch it manually:

   ```sh
   quickshell --no-duplicate --path "${XDG_CONFIG_HOME:-$HOME/.config}/hypr/qml"
   ```

7. Quickshell watches its QML files and reloads them when saved. Reload the Hyprland Lua config with `hyprctl reload`. For a manual Quickshell restart:

   ```sh
   pkill -x quickshell
   quickshell --no-duplicate --path "${XDG_CONFIG_HOME:-$HOME/.config}/hypr/qml" &
   disown
   ```

The wallpaper helper stores the selected path under `${XDG_CACHE_HOME:-$HOME/.cache}/current_wallpaper`. Hyprland reapplies that saved wallpaper at startup. On Niri the helper also writes `overview_wallpaper.png` and starts `swaybg` if available.

## Keybindings

`SUPER` means the Windows/Command key. These are the bindings in `modules/keybinds.lua`.

### Windows and applications

| Binding | Action |
| --- | --- |
| `SUPER+Enter` | Open the first available terminal |
| `SUPER+Q` | Close the focused window |
| `SUPER+M` | Log out of Hyprland; uses `hyprshutdown` when installed |
| `SUPER+L` | Lock with Hyprlock |
| `SUPER+E` | Open the first available file manager |
| `SUPER+R` | Open the first available external application menu |
| `SUPER+V` | Toggle floating for the focused window |
| `SUPER+P` | Toggle pseudo tiling |
| `SUPER+J` | Toggle the Dwindle split |
| `CTRL+Space` | Toggle the Quickshell application launcher |
| `SUPER+W` | Toggle the Quickshell wallpaper picker |
| `SUPER+CTRL+ALT+/` | Toggle the Quickshell application launcher |
| `SUPER+CTRL+ALT+P` | Toggle the Quickshell power menu |
| `SUPER+CTRL+ALT+W` | Toggle the Quickshell wallpaper picker |

### Workspaces and window movement

| Binding | Action |
| --- | --- |
| `SUPER+1` … `SUPER+9` | Focus workspaces 1–9 |
| `SUPER+0` | Focus workspace 10 |
| `SUPER+SHIFT+1` … `SUPER+SHIFT+0` | Move the focused window to workspaces 1–10 |
| `SUPER+S` | Toggle the `magic` special workspace |
| `SUPER+CTRL+Left/Right` | Focus the previous/next workspace |
| `SUPER+CTRL+H/L` | Focus the previous/next workspace |
| `SUPER+CTRL+SHIFT+Left/Right` | Move the focused window to the previous/next workspace |
| `SUPER+CTRL+SHIFT+H/L` | Move the focused window to the previous/next workspace |
| `SUPER+Left/Right/Up/Down` | Move focus between neighboring windows |
| `SUPER+SHIFT+Left/Right` | Swap the focused window with its neighbor |
| `SUPER+SHIFT+H/L` | Swap the focused window with its left/right neighbor |
| `SUPER+mouse wheel` | Change workspaces |
| `SUPER+left mouse drag` | Move a window |
| `SUPER+right mouse drag` | Resize a window |
| Three-finger horizontal touchpad swipe | Change workspaces |

### Screenshots, audio, brightness, and media

| Binding | Action |
| --- | --- |
| `SUPER+SHIFT+S` | Select a region with `slurp`, capture it with `grim`, and copy it with `wl-copy` |
| `SUPER+ALT+Left/Right/Up/Down` or `SUPER+ALT+H/J/K/L` | Resize the focused window |
| `XF86AudioRaiseVolume` / `XF86AudioLowerVolume` | Raise/lower volume by 5% |
| `XF86AudioMute` | Toggle output mute |
| `XF86AudioMicMute` | Toggle microphone mute |
| `XF86MonBrightnessUp` / `XF86MonBrightnessDown` | Raise/lower brightness by 5% with `brightnessctl` |
| `XF86AudioPlay` / `XF86AudioPause` | Toggle media playback with `playerctl` |
| `XF86AudioNext` / `XF86AudioPrev` | Next/previous media track with `playerctl` |

## Bar Controls

| Bar item | Action |
| --- | --- |
| Launcher icon | Toggle the Quickshell application launcher |
| Workspace number | Left-click to focus that workspace |
| Clock | Hover to show the calendar |
| CPU or memory | Left-click to open `btop`, `htop`, or `top` in a terminal |
| Brightness | Left-click/scroll up to raise; right-click/scroll down to lower |
| Volume | Left-click to open a mixer; right-click to mute; scroll to adjust volume |
| Network | Show connection state and transfer rates; left-click to open a network tool |
| Bluetooth | Show adapter state; left-click to open a Bluetooth manager |
| Battery | Show charge and power state when UPower reports a laptop battery |
| Power icon | Toggle the power menu |
| Notification card | Left- or right-click to dismiss |

## Troubleshooting

- **No workspaces:** verify Quickshell is running inside the compositor session. The Hyprland workspace list also needs `python`.
- **Workspace clicks report a dispatcher syntax error:** use Quickshell 0.3.0+ and Hyprland Lua mode; the Lua dispatcher format is different from legacy hyprlang syntax.
- **No brightness control:** install `brightnessctl` and check that the user can access the backlight device. The read-only indicator may still work through sysfs.
- **No audio controls:** check `wpctl status` and verify PipeWire/WirePlumber is running with a default sink.
- **No network or Bluetooth status:** install/start NetworkManager or BlueZ as applicable. These indicators hide or degrade when the optional tools/services are absent.
- **Lock screen does not authenticate:** install `hyprlock` and verify that PAM service `login` is configured.
- **Wallpaper does not change:** install `awww` (or `swww` on distributions that still package it), then confirm the image path is readable.
- **Quickshell cannot register notifications:** stop the competing notification daemon and check for duplicate Quickshell instances.
- **Qt/Quickshell version warning:** perform a full system upgrade. If a locally built Quickshell remains linked against an older Qt build, rebuild it against the installed Qt version.

## References

- [Hyprland Lua configuration](https://wiki.hypr.land/configuring/)
- [Hyprland monitor rules](https://wiki.hypr.land/configuring/core/monitors/)
- [Quickshell documentation](https://quickshell.org/docs/)
- [Arch Linux package: Quickshell](https://archlinux.org/packages/extra/x86_64/quickshell/)
- [Arch Linux package: awww](https://archlinux.org/packages/extra/x86_64/awww/)
- [Arch Linux package: networkmanager-dmenu](https://archlinux.org/packages/extra/any/networkmanager-dmenu/)
- [Arch Linux package: nm-connection-editor](https://archlinux.org/packages/extra/x86_64/nm-connection-editor/)
