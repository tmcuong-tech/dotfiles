# Quickshell Desktop Shell

A Quickshell based desktop shell for Hyprland. It provides a top bar with an interactive island, app launcher, settings, notifications, desktop widgets, lock screen, on-screen keyboard, capture tools, and system panels.

This repository contains the shell itself. It expects a working Linux Wayland desktop with Hyprland and Quickshell; it is not a complete desktop installation or a standalone compositor configuration. Some integrations (notably the configurable global shortcuts) are designed to work with the companion Hyprland `keybinds.lua` setup.

## Repository layout

```text
.
├── shell.qml             # Shell entry point and global shortcut actions
├── Commands.qml          # IPC commands exposed through `qs ipc call`
├── qmldir                # QML module and singleton registrations
├── bar/                  # Bar, widgets, island panels and controls
├── capture/              # Screenshot and capture surfaces
├── components/           # Shared UI components
├── deck/                 # Deck interface
├── desktop/              # Desktop widgets, faces and picker
├── dock/                 # Dock UI
├── lock/                 # Lock screen UI
├── osk/                  # On-screen keyboard
├── scripts/              # Python helpers and theme/capture tools
├── services/             # Shell state, system integrations and data services
├── settings/             # Settings window and sections
└── theme/                # Colors, palettes, typography and translations
```

## Included features and applications

- **Panels and navigation:** launcher, app search, clipboard and emoji search, workspace overview, quick controls, notifications, media controls and a key cheatsheet.
- **Desktop:** bar, dock, tray, desktop widgets, dynamic island, lock screen and on-screen keyboard.
- **System tools:** Wi-Fi, Bluetooth, audio, brightness, battery, monitor layout, system statistics, updates and screen-time tracking.
- **Productivity:** notes, task board, calendar, timers, weather, markets, GitHub and development-server panels.
- **Capture and personalization:** screenshots, recording, OCR, color picker, camera effects, wallpapers and adaptive themes.
- **Optional integrations:** virtual machines, Claude/Codex usage, games and animated pet.

The launcher uses installed desktop entries. Other application integrations are optional and appear or work when their backing program/service is installed.

## Requirements

### Core

- Linux with a Wayland session
- Hyprland
- Quickshell, including its `Hyprland` and `Io` QML modules
- Qt Quick runtime modules used by the installed Quickshell build
- Python 3
- `hyprctl` (provided by Hyprland)
- `systemd` user session and D-Bus

### Common helper programs

These are used by shell features. Install the ones for the features you want:

- `NetworkManager` (`nmcli`) for network controls
- PipeWire and WirePlumber (`wpctl`); PulseAudio compatibility tools (`pactl`) for audio and recording
- `wl-clipboard` for clipboard operations
- `grim`, `slurp`, `satty`, `tesseract` and `ffmpeg` for capture, annotation, OCR and recording
- `curl` and `git` for online data and repository information
- `kitty` for terminal-related integration
- `mpv` and `mpvpaper` for animated wallpapers
- `hyprpicker` for color picking
- `brightnessctl` or a compatible brightness backend, depending on hardware
- `playerctl` for media-player controls, when required by the player

Some optional Python features need third-party modules, for example `mediapipe` for camera effects. The relevant panel requires its corresponding Python module and external service. Review imports and feature checks in `scripts/` before installing optional dependencies.

## Install packages

Package names differ by distribution and Quickshell availability varies. The following is an example for Arch Linux; install Quickshell from a repository/AUR source appropriate to your system. Review the package list and remove optional packages you do not need.

```sh
sudo pacman -S hyprland python qt6-wayland networkmanager pipewire wireplumber \
  pipewire-pulse wl-clipboard grim slurp satty tesseract ffmpeg curl git kitty \
  mpv hyprpicker brightnessctl playerctl
```

Enable NetworkManager if it is not already running:

```sh
sudo systemctl enable --now NetworkManager
```

For camera effects, install the Python dependencies required by `scripts/camera.py` using your distribution's recommended Python packaging method. Do not use `sudo pip` against the system Python.

## Setup

1. Install and configure Hyprland and Quickshell. Make sure the `qs` command is available in your Wayland session.
2. Place this repository at `~/.config/quickshell` (or update the launch command to point to its location).
3. Create a wallpaper folder at `~/Pictures/Wallpapers` if you want to use the wallpaper manager. Add image files there; animated video wallpapers additionally require `mpvpaper` and `ffmpeg`.
4. Start the shell from Hyprland, for example:

   ```ini
   exec-once = qs -c quickshell
   ```

   The exact `qs` command/config name depends on how Quickshell is packaged and how this directory is registered. If needed, launch the entry point directly with `qs -p ~/.config/quickshell/shell.qml`.
5. Configure Hyprland shortcuts using the companion `keybinds.lua` integration. The shell's **Settings → Keys** page manages shortcut profiles and writes the active bindings for that integration; applying changes reloads Hyprland. Without the companion keybind integration, the shell UI can still run, but most configurable global shortcuts will not be bound.
6. Open Settings from the shell and adjust monitors, appearance, bar, widgets, modules, launcher, dock and key profiles to suit your setup.

Configuration and generated state are stored in XDG locations (primarily `~/.config`, `~/.local/state/quickshell` and `~/.cache`); the shell creates its state as needed.

## Keymap

Shortcut names and actions are declared in `shell.qml`; actual key combinations are supplied by the companion Hyprland keybind integration and can be changed in **Settings → Keys**. The repository does not contain the `keybinds.lua` file, so there is no authoritative default key-combination list here. The in-shell key cheatsheet shows the active bindings once the integration is installed.

Available shortcut actions include:

| Action | What it does |
| --- | --- |
| Launcher / Super tap | Opens the launcher |
| Controls | Opens quick controls |
| Overview / Stats / Session / Lock / Settings | Opens the corresponding system view |
| Appearance / Palette | Opens appearance controls or palette selection |
| Pet / Games / Notes / Board | Opens the corresponding panel |
| Keys / Cheatsheet window | Shows shortcuts in the island or a window |
| Zen / OSK / Widgets / Arrange widgets | Controls the bar, keyboard and desktop widgets |
| Media / Connectivity / Dismiss notification | Opens media or connectivity controls, or dismisses a notification |
| Game / Layout | Toggles game mode or cycles the layout |
| Packages / Machines / Servers / Screen time / Camera | Opens the matching utility panel |
| Clipboard / Emoji / Picker | Opens clipboard or emoji search, or the color picker |
| Capture / Region / Window / Screen / Annotate / OCR / Record | Starts the matching capture action |
| Brightness up/down | Adjusts the focused screen's brightness |

The exact modifier and key for each action depend on the active key profile. Rebind them in **Settings → Keys** rather than relying on a distro-specific default.

## IPC

`Commands.qml` exposes shell actions through Quickshell IPC. The general form is:

```sh
qs ipc call <target> <verb> [arguments...]
```

For example, the wallpaper command is documented in `Commands.qml` as:

```sh
qs ipc call wallpaper set /path/to/image
```

Inspect `Commands.qml` for the supported targets and verbs.
