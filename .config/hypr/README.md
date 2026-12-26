# Hyprland + Tide Island configuration

Portable Hyprland configuration using the Lua API (Hyprland 0.55+). Each module
is loaded in order, followed by an optional local override in
`~/.config/hypr/custom/<module>.lua` so machine-specific settings never require
editing the base modules.

```text
hyprland.lua
xdph.conf
modules/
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

- `modules/programs.lua` keeps the terminal, file manager, browser, screenshots,
  and Tide IPC commands together. Change those commands in one place when
  moving the config to a machine with different applications.
- `modules/monitors.lua` uses preferred mode, automatic placement, and scale 1.
  Override the scale per machine in `custom/monitors.lua` if needed.
- `modules/env.lua` selects `~/.config/qml` when it contains `shell.qml`, so
  Tide Island, its IPC shortcuts, and its Settings app share the same shell.
- `modules/autostart.lua` starts the wallpaper daemon on the `hyprland.start`
  event and guards Tide Island against repeated start notifications.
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
