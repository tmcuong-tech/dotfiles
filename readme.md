# Personal Hyprland + Quickshell Setup

Personal Arch Linux dotfiles for a Hyprland desktop with a custom Quickshell UI. The repository also includes configurations for Alacritty, Ghostty, Kitty, Neovim, SDDM theme files, and several desktop tools. Alacritty is the terminal currently selected by Hyprland.

## Screenshots

### Desktop

![Hyprland desktop with Quickshell](assets/desktop.png)

### Lock screen

![Quickshell lock screen](assets/lockscreen.png)

### Login screen

![SDDM login screen](assets/login.jpg)

## What's included

| Path | Contents |
|---|---|
| `.config/hypr` | Hyprland Lua configuration, keybindings, window rules, input and appearance |
| `.config/quickshell` | Quickshell bar, launcher, lock screen, widgets, settings and system panels |
| `.config/clockwork` | Orbital SDDM theme files and related scripts |
| `.config/alacritty`, `.config/ghostty`, `.config/kitty` | Alacritty, Ghostty (default), and Kitty terminal configurations |
| `.config/nvim` | Neovim configuration |
| Other `.config` entries | btop, fastfetch, git, lazygit, starship, tmux, yazi, zed and zsh configs |
| `assets` | README screenshots |

## Packages and dependencies

These commands target Arch Linux. Package names and availability can vary on Arch-based distributions. Check the [ArchWiki Hyprland page](https://wiki.archlinux.org/title/Hyprland) and the [Quickshell package page](https://archlinux.org/packages/extra/x86_64/quickshell/) for current installation details.

### Core desktop

```sh
sudo pacman -Syu
sudo pacman -S hyprland quickshell sddm alacritty neovim nautilus \
  xdg-desktop-portal xdg-desktop-portal-hyprland xdg-desktop-portal-gtk \
  pipewire wireplumber pipewire-pulse qt6ct qt6-declarative qt6-5compat qt6-svg \
  xdg-utils hyprcursor networkmanager polkit
```

- **Hyprland 0.55 or newer** is required by this Lua configuration.
- **Quickshell** provides the shell UI and its Qt/QML runtime. `qt6-declarative`, `qt6-svg` and `qt6-5compat` are used by Quickshell and the included SDDM theme.
- **SDDM** is optional if you use another display manager or start Hyprland from a TTY. The theme files are in `.config/clockwork/orbital`.
- **Nautilus** is the configured file manager. The browser shortcut opens the XDG default browser, so install one and set it as the default.
- **PipeWire + WirePlumber** provide audio and `wpctl` controls.
- **NetworkManager** provides the Quickshell Wi-Fi controls (`nmcli`). Enable it if you use it:

  ```sh
  sudo systemctl enable --now NetworkManager
  ```

### Optional tools used by shell features and keybindings

Install these for screenshots, recording, media keys, clipboard, color picking and wallpaper features:

```sh
sudo pacman -S playerctl hyprshot satty hyprpicker imv wl-clipboard \
  grim slurp tesseract ffmpeg curl git mpv mpvpaper brightnessctl
```

Some Quickshell panels also integrate with other programs or services. Examples include `mediapipe` for camera effects, `ddcutil` for compatible external displays, `khal` for calendar data, and virtualization tools for the VM panel. These features are optional; install their dependencies only if you use them. The Hyprland config can also use `hypr-dynamic-cursors` and `hyprglass` plugins, which are not installed by the dotfiles scripts.

## Install with the scripts

Clone the repository and run the installer as your regular user:

```sh
git clone https://github.com/tmcuong-tech/dotfiles.git
cd dotfiles
chmod +x install.sh
./install.sh
```

The script copies each item in the repository's `.config/` directory to `~/.config/`. Existing entries with matching names are backed up beside them using the format `name_DD_MM_YYYY_HH_MM_SS.bak`, then replaced by the repository version. It then runs the Orbital SDDM theme installer, which checks/installs its Arch dependencies and sets the theme as the current SDDM theme. Reboot after installation to apply the full setup.

To uninstall:

```sh
./uninstall.sh
```

The uninstall script backs up each current config entry before removing it, then restores the latest matching `.bak` backup when one exists. It also removes the Orbital SDDM theme and its `10-theme.conf` selection. It does not remove installed packages or disable system services.

## Manual installation

1. Install the packages you need from the sections above.
2. Back up any existing configurations you want to keep, then copy the dotfiles:

   ```sh
   mkdir -p ~/.config
   cp -a .config/. ~/.config/
   ```

   To copy only selected configurations, copy the matching directories individually, for example:

   ```sh
   cp -a .config/hypr ~/.config/
   cp -a .config/quickshell ~/.config/
   cp -a .config/alacritty ~/.config/
   cp -a .config/ghostty ~/.config/
   cp -a .config/kitty ~/.config/
   cp -a .config/nvim ~/.config/
   ```

3. Set a default browser. Replace the desktop entry ID with one installed on your system:

   ```sh
   xdg-settings set default-web-browser firefox.desktop
   ```

4. If you want SDDM, install and select the included Orbital theme manually (the automated installer handles this step for you):

   ```sh
   sudo mkdir -p /usr/share/sddm/themes
   sudo cp -a .config/clockwork/orbital /usr/share/sddm/themes/orbital
   sudo mkdir -p /etc/sddm.conf.d
   sudo tee /etc/sddm.conf.d/10-theme.conf >/dev/null <<'EOF'
   [Theme]
   Current=orbital
   EOF
   sudo systemctl enable sddm
   ```

   Enable only one display manager. See the [ArchWiki SDDM page](https://wiki.archlinux.org/title/SDDM) for display-manager setup and troubleshooting.

5. Log into a Hyprland session. The config starts Quickshell with `qs -d`; many shortcuts expect it to be running.
6. Adjust the keyboard layout, default applications and monitor settings for your hardware. See `.config/hypr/README.md` and `.config/quickshell/README.md` for component details.

## Keymap

`SUPER` means the Windows/Super key. These are the fallback bindings defined by `.config/hypr/modules/keybinds.lua`. Quickshell's **Settings → Keys** can change profile-managed bindings. Press `SUPER + H` to open the live key sheet. Scratchpad bindings can also be configured in Quickshell settings.

### Applications and windows

| Shortcut | Action |
|---|---|
| `SUPER + Enter` | Open Alacritty |
| `SUPER + E` | Open Nautilus |
| `SUPER + B` | Open the XDG default browser |
| `SUPER + Q` | Close the focused window |
| `SUPER + SHIFT + Q` | Kill the focused window |
| `SUPER + F` | Toggle fullscreen |
| `SUPER + SHIFT + F` | Toggle maximized state while keeping the bar |
| `SUPER + SHIFT + Space` | Toggle floating/tiled; center and resize to 60% when floating |
| `SUPER + P` | Toggle pseudo-tiling |
| `SUPER + J` | Flip dwindle split or cycle master orientation |
| `SUPER + SHIFT + L` | Cycle layout |
| `SUPER + Arrow` | Focus a window in that direction |
| `SUPER + ALT + Arrow` or `SUPER + ALT + H/J/K/L` | Resize the focused window |
| `SUPER + SHIFT + Arrow` | Move the focused window in that direction |
| `ALT + Tab` / `ALT + SHIFT + Tab` | Focus next / previous window |
| `SUPER + Left mouse button` drag | Move the window |
| `SUPER + Right mouse button` drag | Resize the window |

### Workspaces and screens

| Shortcut | Action |
|---|---|
| `SUPER + 1` … `SUPER + 9`, `SUPER + 0` | Switch to workspace 1–10 on the current screen; pressing the active number returns to the previous workspace |
| `SUPER + ALT + 1` … `SUPER + ALT + 0` | Move the focused window to workspace 1–10 |
| `SUPER + CTRL + Right` or `SUPER + CTRL + L` | Next workspace |
| `SUPER + CTRL + Left` or `SUPER + CTRL + H` | Previous workspace |
| `SUPER + SHIFT + CTRL + Right` or `… + L` | Move the window to the next workspace |
| `SUPER + SHIFT + CTRL + Left` or `… + H` | Move the window to the previous workspace |
| `SUPER + Mouse wheel` | Cycle workspaces |
| `SUPER + Z` | Show or hide the scratchpad |
| `SUPER + SHIFT + Z` | Send the focused window to/from the scratchpad |
| `SUPER + ALT + CTRL + Left/Right` | Send the focused window to the screen on that side |
| `SUPER + ALT + SHIFT + Left/Right` | Take the workspace to the screen on that side |

### Quickshell, session and utilities

| Shortcut | Action |
|---|---|
| Tap `SUPER` | Open launcher when enabled in shell settings |
| `SUPER + Space` | Open launcher |
| `SUPER + A` | Open control centre |
| `SUPER + Tab` | Open workspace overview |
| `SUPER + ,` | Open settings |
| `SUPER + W` / `SUPER + SHIFT + T` | Open appearance / palette |
| `SUPER + U` | Open system statistics |
| `SUPER + SHIFT + P` | Open pet panel |
| `SUPER + G` / `SUPER + SHIFT + G` | Open games / toggle game mode |
| `SUPER + S` / `SUPER + K` | Open notes / task board |
| `SUPER + H` / `SUPER + SHIFT + H` | Show key sheet / open it in a window |
| `SUPER + CTRL + B` / `SUPER + CTRL + W` | Hide or show bar / desktop widgets |
| `SUPER + I` | Open packages panel |
| `SUPER + SHIFT + M` | Open virtual machines panel |
| `SUPER + O` / `SUPER + Y` | Open development servers / screen time |
| `SUPER + SHIFT + W` | Open camera effects |
| `SUPER + V` / `SUPER + .` | Open clipboard history / emoji picker |
| `SUPER + SHIFT + C` | Pick a color from the screen |
| `SUPER + SHIFT + S` or `Print` | Open capture interface |
| `SUPER + SHIFT + R` | Start or stop screen recording |
| `SUPER + X`, `CTRL + ALT + Delete`, or power key | Open session menu |
| `SUPER + L` | Lock the screen |
| `SUPER + SHIFT + E` | Exit Hyprland |
| `SUPER + SHIFT + D` | Turn the screen off or back on |
| `SUPER + CTRL + R` | Restart Quickshell |

Capture region/window/screen, annotate, OCR, widget editing, media, connectivity and notification dismissal have no default key. Assign them in Quickshell **Settings → Keys**.

### Media and hardware keys

| Key | Action |
|---|---|
| `XF86AudioRaiseVolume` / `XF86AudioLowerVolume` | Raise / lower output volume |
| `XF86AudioMute` | Toggle output mute |
| `XF86AudioMicMute` or Acer `XF86Launch6` | Toggle microphone mute |
| `XF86MonBrightnessUp` / `XF86MonBrightnessDown` | Raise / lower display brightness through Quickshell |
| `XF86AudioPlay` / `XF86AudioPause` | Play or pause media |
| `XF86AudioNext` / `XF86AudioPrev` | Next / previous track |
| `Caps Lock` | Report Caps Lock state to Quickshell |
| Lid open / close switch | Notify Quickshell of lid state |

## Notes

- This is a personal Arch Linux Hyprland configuration and may not be fully compatible with every system or hardware setup.
- The installer copies user configuration and installs/selects the Orbital SDDM theme. It does not install the general desktop package list or enable/disable system services.
- The configuration contains personal monitor, application and window-rule assumptions. Review it before use and adjust it for your machine.
