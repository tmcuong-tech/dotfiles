# Quickshell Configuration

A Wayland desktop shell configuration built with Quickshell and Qt Quick. It provides a top bar, application launcher, notifications, a PAM-backed session lock screen, a power menu, and a wallpaper picker. System indicators and workspace switching support Niri, Hyprland, and Sway.

## Requirements

### Required

- Linux running a Wayland compositor. Niri, Hyprland, and Sway are supported for workspace display and switching.
- Quickshell with the Qt 6 QML modules used by this config available. The package must include the Wayland, PAM, Notifications, PipeWire, and UPower Quickshell modules. Use a package build that enables these modules.
- **JetBrainsMono Nerd Font**. The font family is set in `Theme.qml`; regular JetBrains Mono without Nerd Font glyphs will leave icons missing.
- A working session bus and the usual base Linux tools (`sh`, `awk`, `grep`, `find`, `ip`, and `pkill`).
- No competing `org.freedesktop.Notifications` daemon active or D-Bus-activatable (such as `mako`, `dunst`, or `swaync`), so Quickshell can act as the desktop notification daemon.
- A working PipeWire audio session and `wpctl` (`wireplumber`) for volume controls.
- PAM login configuration named `login` for the lock screen. The lock screen authenticates through Quickshell's PAM integration.

### Optional integrations

These enable particular indicators, click actions, or wallpaper behavior. Missing optional tools generally only disable that integration.

| Package / command | Used for |
| --- | --- |
| `brightnessctl` | Backlight indicator and brightness adjustment; sysfs is used as a read-only fallback for the indicator. |
| `nmcli` | NetworkManager connection detection; network detection has a sysfs fallback. |
| `networkmanager_dmenu`, `nm-connection-editor`, or `nmtui` | Open network settings from the network indicator (tried in that order). |
| `bluetoothctl` | Bluetooth indicator state. |
| `blueman-manager` or `overskride` | Open a Bluetooth manager. |
| `pavucontrol`, `pwvucontrol`, or `helvum` | Open an audio mixer from the volume indicator. |
| Terminal emulator | `kitty` is the default; `TERMINAL` can override it, and common emulators (`foot`, `alacritty`, `wezterm`, `ghostty`, `konsole`, `gnome-terminal`, `xterm`) are tried as fallbacks with their respective launch syntax. |
| `btop` | Preferred system monitor; `htop` and `top` are fallbacks. |
| `awww` or `swww` | Apply wallpapers with a transition. The helper tries `awww` first, then `swww`. |
| `swaybg` | Show the generated overview wallpaper backdrop. |
| ImageMagick (`magick` or `convert`) | Generate the blurred overview wallpaper. Without it, the source wallpaper is copied. |
| `python3` | Required by the workspace helper for Hyprland and Sway only. Niri's workspace integration does not need it. |
| systemd or elogind | `loginctl` is preferred for suspend, reboot, power off, and current-session logout; `systemctl` is a fallback for power actions. |

## Installation

### Arch Linux

Install Quickshell and the font, then add the optional tools you want. Package availability can vary by repository and distribution version.

```sh
sudo pacman -S quickshell ttf-jetbrains-mono-nerd pipewire wireplumber upower
```

For a fuller setup with the defaults and common integrations used here:

```sh
sudo pacman -S kitty btop brightnessctl networkmanager bluez-utils pavucontrol blueman imagemagick swww swaybg python
```

For the network menu (`networkmanager_dmenu`) from the AUR:

```sh
yay -S networkmanager-dmenu-git
```

Enable the relevant system services for your machine, for example:

```sh
sudo systemctl enable --now NetworkManager
sudo systemctl enable --now bluetooth
sudo systemctl enable --now upower
```

Do not enable services you do not use. Your PipeWire session manager should also be running in the user session.

### Other distributions

Install Quickshell from a trusted package source for your distribution, ensuring its build includes the modules listed under **Required**. Install JetBrainsMono Nerd Font and any optional commands you need using your distribution's package manager. Package names for Quickshell and Nerd Fonts differ between distributions.

Verify the font is discoverable after installation:

```sh
fc-match "JetBrainsMono Nerd Font"
```

## Setup

1. Place this directory at `~/.config/quickshell`. If the files are already there, no copy step is needed.
2. Ensure the helper scripts are executable:

   ```sh
   chmod +x ~/.config/quickshell/bin/*
   ```

3. Make sure a supported Wayland compositor is running. Workspace indicators are populated when the corresponding compositor socket is available (`NIRI_SOCKET`, `HYPRLAND_INSTANCE_SIGNATURE`, or `SWAYSOCK`).
4. Disable any competing notification daemon so Quickshell's `NotificationServer` (`Notifications.qml`) can register `org.freedesktop.Notifications` and D-Bus does not auto-activate another daemon (such as `mako`, `dunst`, or `swaync`). For example, if `mako` is installed:

   ```sh
   systemctl --user mask --now mako.service
   ```

   If you also remove or disable any compositor autostart lines for `mako`, `dunst`, or `swaync`, Quickshell will handle all desktop notifications automatically.
5. Start the shell from a terminal in the graphical session:

   ```sh
   qs
   ```

   If Quickshell does not select this configuration by default, select the config directory explicitly:

   ```sh
   qs -c ~/.config/quickshell
   ```

   If an instance is already running, restart it with `qs kill && qs -d` instead of starting a second `qs` process (a duplicate instance cannot re-register `org.freedesktop.Notifications`).
6. Add `qs` to your compositor's autostart once it works. For example, use `spawn-at-startup "qs"` in Niri, `exec-once = qs` in Hyprland, or `exec qs` in Sway. Use the syntax appropriate to your compositor configuration.
7. Put wallpaper images in `~/Pictures/Wallpapers` (or another detected Pictures/Wallpapers directory). The picker searches common wallpaper folders and `/usr/share/backgrounds`.

The wallpaper helper records the selected path in `~/.cache/current_wallpaper` and writes the Niri overview backdrop to `~/.cache/overview_wallpaper.png`.

## Keymap and Controls

This repository does **not** define global compositor shortcuts. Bind keys in your Niri, Hyprland, or Sway configuration to the Quickshell IPC commands below. These are suggested bindings; choose keys that do not conflict with your existing setup.

```sh
qs ipc call launcher toggle
qs ipc call power toggle
qs ipc call wallpaper toggle
qs ipc call lock activate
```

| UI / focus | Key or pointer action | Result |
| --- | --- | --- |
| Launcher search field | Type | Filter installed desktop applications. |
| Launcher search field | Up / Down | Move through results. |
| Launcher search field | Enter / Return | Launch the selected application. |
| Launcher | Escape | Close the launcher. |
| Wallpaper search field | Type | Filter image filenames. |
| Wallpaper search field | Arrow keys | Move the selection through the grid. |
| Wallpaper search field | Enter / Return | Apply the selected wallpaper. |
| Wallpaper picker | Escape | Close the picker. |
| Lock screen password field | Enter / Return | Submit the password. |
| Lock screen | Escape | Clear the field, or cancel an active PAM conversation. |
| Power menu | Escape | Close the menu. |
| Top bar launcher / power icons | Left click | Toggle the launcher / power menu. |
| Top bar workspace item | Left click | Focus that workspace. |
| Brightness indicator | Left / right click | Raise / lower brightness by 5%. |
| Brightness indicator | Scroll up / down | Raise / lower brightness by 5%. |
| Volume indicator | Left click | Open an available audio mixer. |
| Volume indicator | Right click | Toggle mute. |
| Volume indicator | Scroll up / down | Raise / lower volume by 5%. |
| CPU / memory indicators | Left click | Open the system monitor in a terminal. |
| Network / Bluetooth indicators | Left click | Open an available settings/manager app. |
| Notification | Left or right click | Dismiss it. |

The power menu provides Lock, Suspend, Reboot, Shutdown, and Logout actions. The lock screen also has Reboot and Shutdown buttons.

## Troubleshooting

- **Missing icons or boxes:** confirm `fc-match "JetBrainsMono Nerd Font"` resolves to the Nerd Font family, then restart Quickshell.
- **No workspace indicators:** confirm the shell is running inside a supported compositor session and that its socket environment variable is present. For Hyprland and Sway, install `python3` as well.
- **Volume controls do nothing:** confirm PipeWire/WirePlumber is active and `wpctl status` can see the default audio sink.
- **No brightness control:** install `brightnessctl` and check that your user can access the display backlight device.
- **Lock screen does not authenticate:** check that Quickshell was built with PAM support and that PAM service `login` is configured on the system.
- **Wallpaper does not change:** install `awww` or `swww`, and confirm the wallpaper file path is readable. The blurred Niri overview image is optional and requires `swaybg` to be displayed.
- **Notifications do not appear in Quickshell or `Could not register notification server at org.freedesktop.Notifications`:** another daemon (or a second `qs` instance) already owns `org.freedesktop.Notifications`. Stop and mask any competing service such as `mako` (`systemctl --user mask --now mako.service`) so D-Bus does not auto-activate it, check running instances with `qs list`, and restart with `qs kill && qs -d`. To verify Quickshell owns the bus name, run `gdbus call --session --dest org.freedesktop.Notifications --object-path /org/freedesktop/Notifications --method org.freedesktop.Notifications.GetServerInformation` and confirm it returns `quickshell`.