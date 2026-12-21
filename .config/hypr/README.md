# Hyprland Configuration

Personal Hyprland configuration written for **Hyprland 0.55 or newer**, which uses the Lua configuration API. The examples below target Arch Linux and use `pacman`.

This repository contains the compositor configuration. It expects a separate **Quickshell desktop shell** to provide the bar, launcher, settings, notifications, and other shell features. The Quickshell source and its setup scripts are not included in this directory.

## Directory structure

```text
~/.config/hypr/
├── hyprland.lua          # Loads the modules in order
├── xdph.conf             # XDPH screen-copy options
├── README.md
└── modules/
    ├── animations.lua    # Enables animations; timing comes from Quickshell
    ├── autostart.lua     # Starts Quickshell and awww; reloads Hyprland plugins
    ├── env.lua           # Cursor, Qt theme, and capture-folder environment
    ├── input.lua         # Keyboard, mouse, touchpad, gestures, cursor plugin
    ├── keybinds.lua      # Window, workspace, media, and Quickshell shortcuts
    ├── look.lua          # Gaps, layout, opacity, blur, and visual plugins
    ├── monitors.lua      # Preferred mode and automatic monitor placement
    ├── programs.lua      # Terminal, file manager, and browser commands
    └── windowrules.lua   # Window and layer rules
```

Hyprland loads each module from `hyprland.lua`. After each module, it also loads `~/.config/hypr/custom/<module>.lua` if present. Use this `custom/` directory for personal overrides that should stay separate from the supplied modules.

## Applications and packages

### Required for the configured session

Install the compositor, shell, configured terminal and file manager, wallpaper daemon, portal, and audio services:

```sh
sudo pacman -Syu
sudo pacman -S hyprland quickshell alacritty nautilus awww \
  xdg-desktop-portal-hyprland pipewire wireplumber qt6ct xdg-utils hyprcursor
```

The system must have a working PipeWire audio stack. `wpctl` is provided by the PipeWire/WirePlumber setup. Choose a browser and set it as the XDG default; `modules/programs.lua` launches the browser registered with `xdg-settings`.

### Optional tools used by shortcuts or window rules

Install these for the corresponding media controls, screenshots, color picker, and image preview:

```sh
sudo pacman -S playerctl hyprshot satty hyprpicker imv
```

`hyprshutdown` is optional; the exit shortcut falls back to Hyprland's exit dispatcher if it is not installed. The `xdg-desktop-portal-hyprland` portal and a compatible desktop portal setup are needed for screen capture and sharing. The cursor setup also expects a Bibata XCursor theme; `./setup cursors` is the documented way this config fetches it, but that script is provided by the companion project rather than this repository.

### Hyprland plugins and cursors

The configuration has optional integration for `hypr-dynamic-cursors` and `hyprglass`. Without the plugins, the rest of the config still loads; shake-to-find and glass effects are unavailable. The Lua modules refer to `./setup plugins` and `./setup cursors`, but those setup commands are **not part of this repository**. Install/build those components using the setup instructions from the companion desktop-shell project, or omit them.

## Setup

1. Install the packages above and make sure the installed Hyprland version is at least 0.55.
2. Place this repository's files in `~/.config/hypr/`. If replacing an existing config, back it up first.
3. Set a default browser, for example:

   ```sh
   xdg-settings set default-web-browser firefox.desktop
   ```

   Replace `firefox.desktop` with the desktop-entry ID of your installed browser. To inspect the current value, run `xdg-settings get default-web-browser`.

4. Install and configure the companion Quickshell desktop shell. The autostart module runs `qs -d`; many shortcuts call Quickshell globals and need that shell to be running.
5. Start a Hyprland session from your display manager or a TTY. The main config file is `~/.config/hypr/hyprland.lua`.
6. Adjust the default apps in `modules/programs.lua`, keyboard layout in `modules/input.lua`, and monitor profile through the shell's display settings or a local custom module.

The shell owns notification handling, so this config does not start a separate notification daemon. Monitor arrangements and animation timing are also supplied at runtime by the shell. `xdph.conf` contains an XDPH screencopy option and is intended to be read by the Hyprland portal.

## Keybindings

`SUPER` means the Windows/Super key. The Quickshell settings can rebind profile-managed shortcuts; the table lists the fallback bindings in `modules/keybinds.lua`. `SUPER + H` opens the full live key sheet.

### Applications and windows

| Shortcut | Action |
|---|---|
| `SUPER + Enter` | Open terminal (Alacritty) |
| `SUPER + E` | Open file manager (Nautilus) |
| `SUPER + B` | Open the XDG default browser |
| `SUPER + Q` | Close focused window |
| `SUPER + SHIFT + Q` | Kill focused window |
| `SUPER + F` | Toggle fullscreen |
| `SUPER + SHIFT + F` | Toggle maximized state while keeping the bar |
| `SUPER + SHIFT + Space` | Toggle floating/tiled; center and size to 60% when floating |
| `SUPER + P` | Toggle pseudo-tiling |
| `SUPER + J` | Flip the dwindle split or cycle master orientation |
| `SUPER + SHIFT + L` | Cycle layout (Quickshell) |
| `SUPER + Arrow` | Focus the window in that direction |
| `SUPER + ALT + Arrow` or `SUPER + ALT + H/J/K/L` | Resize the focused window |
| `SUPER + SHIFT + Arrow` | Move the focused window in that direction |
| `ALT + Tab` / `ALT + SHIFT + Tab` | Next / previous window |
| `SUPER + left mouse button` drag | Move window |
| `SUPER + right mouse button` drag | Resize window |

### Workspaces and screens

| Shortcut | Action |
|---|---|
| `SUPER + 1` … `SUPER + 9`, `SUPER + 0` | Switch to workspaces 1–10 on the current screen; pressing the current number returns to the previous workspace |
| `SUPER + ALT + 1` … `SUPER + ALT + 0` | Move the focused window to workspace 1–10 |
| `SUPER + CTRL + Right` or `SUPER + CTRL + L` | Next workspace |
| `SUPER + CTRL + Left` or `SUPER + CTRL + H` | Previous workspace |
| `SUPER + SHIFT + CTRL + Right` or `… + L` | Move window to next workspace |
| `SUPER + SHIFT + CTRL + Left` or `… + H` | Move window to previous workspace |
| `SUPER + mouse wheel` | Cycle workspaces |
| `SUPER + Z` | Show or hide scratchpad |
| `SUPER + SHIFT + Z` | Send focused window to/from scratchpad |
| `SUPER + ALT + CTRL + Left/Right` | Send focused window to the screen on that side |
| `SUPER + ALT + SHIFT + Left/Right` | Take the workspace to the screen on that side |

With multiple monitors, the Quickshell display settings determine whether workspaces are shared or each screen has its own set of ten.

### Quickshell, session, and utilities

| Shortcut | Action |
|---|---|
| `SUPER` tap | Open launcher when enabled in shell settings |
| `SUPER + Space` | Open launcher |
| `SUPER + A` | Control centre |
| `SUPER + Tab` | Workspace overview |
| `SUPER + ,` | Settings |
| `SUPER + W` / `SUPER + SHIFT + T` | Appearance / palette |
| `SUPER + U` | System statistics |
| `SUPER + SHIFT + P` | Pet |
| `SUPER + G` / `SUPER + SHIFT + G` | Games / toggle game mode |
| `SUPER + S` / `SUPER + K` | Notes / task board |
| `SUPER + H` / `SUPER + SHIFT + H` | Show every key / open key sheet in a window |
| `SUPER + CTRL + B` / `SUPER + CTRL + W` | Hide or show bar / desktop widgets |
| `SUPER + I` | Packages panel |
| `SUPER + SHIFT + M` | Virtual machines |
| `SUPER + O` / `SUPER + Y` | Development servers / screen time |
| `SUPER + SHIFT + W` | Camera effects |
| `SUPER + V` / `SUPER + .` | Clipboard history / emoji picker |
| `SUPER + SHIFT + C` | Pick screen color |
| `SUPER + SHIFT + S` or `Print` | Open capture interface |
| `SUPER + SHIFT + R` | Start or stop screen recording |
| `SUPER + X`, `CTRL + ALT + Delete`, or power key | Session menu |
| `SUPER + L` | Lock screen |
| `SUPER + SHIFT + E` | Exit Hyprland |
| `SUPER + SHIFT + D` | Turn screen off or back on |
| `SUPER + CTRL + R` | Restart Quickshell |

Direct capture actions, widget editing, media, connectivity, and notification dismissal have no default key. They can be assigned in Quickshell settings.

### Media keys

| Key | Action |
|---|---|
| Volume up/down | Change default output volume |
| Volume mute | Toggle output mute |
| Microphone mute (or Acer `XF86Launch6`) | Toggle input mute |
| Brightness up/down | Change display brightness through Quickshell |
| Play/pause, next, previous | Control media through `playerctl` |
| Caps Lock | Report Caps Lock state to Quickshell |

## Customization

- Change `terminal`, `file_manager`, or `browser` in `modules/programs.lua`.
- Change keyboard layout, repeat rate, touchpad scrolling, or sensitivity in `modules/input.lua`.
- Edit gaps, opacity, rounding, blur, and default layout in `modules/look.lua`.
- Add a file such as `custom/look.lua` for local overrides. The loader checks `custom/<module>.lua` after loading each standard module.
- Rebind shortcuts from the Quickshell Settings → Keys page. The shell stores profile overrides under `~/.local/state/quickshell/keys.tsv`.

## Notes

- This config uses the Lua API and is not compatible with older Hyprland releases that only load `hyprland.conf`.
- `modules/windowrules.lua` contains a rule for MATLAB R2025b and a specific `practice<number>-Main` app; remove or edit those rules if they do not apply to your system.
- This folder contains no package installer, `setup` executable, or Quickshell application source. The package commands above install the referenced Arch packages; companion-shell and optional plugin setup must be handled separately.
