# Waybar Configuration

A compact Waybar setup with a transparent, rounded Catppuccin-inspired style. The current configuration is set up for **Niri** and includes an optional **Hyprland** workspace module.

## Directory structure

```text
~/.config/waybar/
├── config.jsonc   # Bar layout, modules, and click/scroll actions
├── style.css      # Colors, spacing, fonts, and widget styling
└── README.md      # Setup and configuration notes
```

## Requirements

### Required

- Waybar with support for the compositor you use:
  - **Niri**: support for `niri/workspaces`
  - **Hyprland**: support for `hyprland/workspaces`
- **JetBrainsMono Nerd Font** (the CSS family name is `JetBrainsMono Nerd Font`); Nerd Font glyphs are used for the icons.
- **Rofi** with Wayland support (`rofi-wayland` on Arch Linux) for the application launcher, calendar, and power menu.
- `bash`, `sed`, `xargs`, `cal`, and `systemctl` for configured actions. `cal` is provided by `util-linux` on Arch Linux.

### Required by enabled modules/actions

- `kitty` and `btop` — open the system monitor from the CPU and memory widgets.
- `brightnessctl` — change screen brightness.
- `pavucontrol` and `wpctl` — open audio controls and adjust/mute audio. `wpctl` is provided by WirePlumber.
- NetworkManager tools — `nm-connection-editor` and `nmtui` for network controls.
- `blueman` and the BlueZ service — open Bluetooth controls.

The battery widget needs a battery exposed by the system. The relevant compositor tools (`niri` or `hyprctl`) are needed for workspace actions and the power menu's logout action.

## Install packages (Arch Linux)

Install Waybar, the utilities used by the configured actions, and the font:

```sh
sudo pacman -S --needed \
  waybar rofi-wayland ttf-jetbrains-mono-nerd \
  kitty btop brightnessctl pavucontrol wireplumber \
  networkmanager network-manager-applet bluez blueman \
  util-linux
```

If a package is unavailable in your enabled repositories, install the equivalent package from a trusted source. On other distributions, install the same applications using that distribution's package manager. In particular, make sure your Rofi build supports Wayland and that `wpctl`, `nm-connection-editor`, `nmtui`, and `cal` are available.

Enable the system services used by the widgets (if they are not already enabled):

```sh
sudo systemctl enable --now NetworkManager bluetooth
```

For PipeWire audio with WirePlumber, enable the user services if your distribution does not start them automatically:

```sh
systemctl --user enable --now pipewire pipewire-pulse wireplumber
```

## Setup

1. Copy `config.jsonc` and `style.css` into `~/.config/waybar/`. If these files are already in that directory, no copy is needed.
2. Verify that the font is installed. Log out and back in if your desktop session needs to reload its font cache.
3. Check that the selected compositor matches your session (see [Compositor selection](#compositor-selection)).
4. Start Waybar:

   ```sh
   waybar -c ~/.config/waybar/config.jsonc -s ~/.config/waybar/style.css
   ```

   Add Waybar to your compositor's startup configuration if you want it to launch automatically. Stop any existing Waybar instance before starting another.

## Compositor selection

The current `modules-left` configuration enables `niri/workspaces` and leaves `hyprland/workspaces` commented out.

- **Niri:** keep `niri/workspaces` enabled and `hyprland/workspaces` commented.
- **Hyprland:** comment out `niri/workspaces` and enable `hyprland/workspaces`.

The corresponding module definitions are already present in `config.jsonc`. The power menu's logout action tries `hyprctl dispatch exit` and then `niri msg action quit`.

## Mouse actions

There are no global keyboard shortcuts defined in these Waybar files. These are the per-widget mouse actions configured in `config.jsonc`:

| Widget | Action |
| --- | --- |
| Distro icon | Left-click: open the Rofi application launcher (`rofi -show drun`). |
| Workspaces | Left-click a workspace to activate it. With Hyprland, scroll up/down to move between workspaces. |
| Clock | Left-click: show the current month in a Rofi calendar. |
| CPU / Memory | Left-click: open `btop` in Kitty. |
| Backlight | Left-click or scroll up: increase brightness by 5%; right-click or scroll down: decrease it by 5%. |
| Audio | Left-click: open `pavucontrol`; right-click: toggle mute; scroll up/down: change volume by 5%. |
| Network | Left-click: open `nm-connection-editor`; right-click: open `nmtui` in Kitty. |
| Bluetooth | Left-click: open Blueman Manager. |
| Power icon | Left-click: open a menu for shutdown, reboot, suspend, or logout. |

## Customization

- Change the bar layout, enabled modules, and widget actions in `config.jsonc`.
- Change colors, font size, spacing, and rounded backgrounds in `style.css`.
- The clock uses the `en_US.UTF-8` locale. Install or enable that locale if the displayed date does not match your system.
