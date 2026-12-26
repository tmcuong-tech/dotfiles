# Hyprland + Tide Island configuration

Portable Hyprland configuration using the Lua API (Hyprland 0.55+). Each module
is loaded in order, followed by an optional local override in
`~/.config/hypr/custom/<module>.lua` so machine-specific settings never require
editing the base modules.

```text
hyprland.lua
xdph.conf
modules/
├── utils.lua
├── programs.lua
├── monitors.lua
├── env.lua
├── autostart.lua
├── look.lua
├── animations.lua
├── input.lua
├── keybinds.lua
└── windowrules.lua
```

## Multi-machine portability

- `modules/programs.lua` picks the first installed tool for terminal
  (`ghostty` → `kitty` → `alacritty` → `foot` → `wezterm` → `xterm`), file
  manager (`nautilus` → `thunar` → `dolphin` → `pcmanfm` → `nemo`), default
  browser, screenshot tool (`hyprshot` → `grim`+`slurp`+`wl-copy`), wallpaper
  daemon (`awww-daemon` → `swww-daemon`), and polkit agent.
- `modules/monitors.lua` uses `scale = "auto"` so HiDPI and 1080p displays both
  work cleanly out of the box. Override per machine in `custom/monitors.lua`.
- `modules/env.lua` only enables `QT_QPA_PLATFORMTHEME=qt6ct` when `qt6ct` is
  installed and `fcitx5` env vars when `fcitx5` is installed.
- `modules/autostart.lua` syncs Wayland session variables to D-Bus/systemd,
  guards daemons against duplicate launches, and starts `tide-island` (or falls
  back to `~/.config/qml` via `quickshell` if the system launcher is absent).
  Optional tools (`fcitx5`, `hypridle`) start only when available.
- `modules/input.lua` guards `hl.plugin.dynamic_cursors` so missing plugins
  never cause config errors.
- `modules/windowrules.lua` disables Hyprland's layer animation for
  `^tide-island$` so QML morphing and Quickshell `BackgroundEffect` blur remain
  crisp.

## Shortcuts (conflict-free)

Core Hyprland bindings and Tide Island's managed IPC block both live in
`modules/keybinds.lua`, synced with `~/.config/tide-island/userconfig.json` and
`~/.config/tide-island/hyprland-shortcuts.conf`.

| Shortcut | Action |
| --- | --- |
| `Super + Return` | Terminal |
| `Super + E` | File manager |
| `Super + B` | Default browser |
| `Super + Q` | Close window |
| `Super + M` / `F` / `V` | Exit / fullscreen / float |
| `Super + Arrows` or `HJKL` | Focus window (`+ Shift` swap, `+ Alt` resize) |
| `Super + Ctrl + Left/Right/H/L` | Switch workspace (`+ Shift` move window) |
| `Super + 1..0` | Focus workspace 1..10 (`+ Shift` move window) |
| `Super + Shift + S` / `Print` | Region / full-screen screenshot |
| `Super + Tab` | Tide workspace overview |
| `Super + [` / `Super + ]` | Previous / next island page |
| `Super + D` / `Super + T` | Clock / timer |
| `Super + Shift + M` | Music player |
| `Super + C` / `Super + P` | Control center / power menu |
| `Super + Escape` | Lock screen |
| `Super + N` / `Super + W` | Notifications / wallpaper picker |
| `Super + /` / `Super + O` | App launcher / file shelf |
| `Super + Shift + V` | Clipboard history |
| `Super + Shift + E` | Weather |
| `Super + Shift + C` | Calendar |
| `Super + Shift + F` | Show or hide the island |
| `XF86Audio*` / `XF86MonBrightness*` | Volume, mute, media, brightness (works while locked) |
