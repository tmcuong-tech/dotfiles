# Personal Hyprland + Tide Island Dotfiles

Portable Arch Linux dotfiles built around a modular **Hyprland (Lua API)** desktop and the **Tide Island** Quickshell UI, along with the **Orbital** SDDM (Qt6) login theme and terminal/editor configurations.

## What's included

| Path | Contents |
|---|---|
| `.config/hypr` | Modular Hyprland Lua config (0.55+) with multi-machine fallbacks and `custom/*.lua` local overrides |
| `.config/qml` | Tide Island source tree (Quickshell UI, `IslandBackend` C++ QML module, `lyricsmpris`, and settings app) |
| `.config/clockwork` | Orbital SDDM (Qt6) login screen theme and its install/uninstall scripts |
| `.config/ghostty`, `.config/kitty`, `.config/alacritty` | Terminal configurations (Hyprland picks Ghostty → Kitty → Alacritty → …) |
| `.config/nvim` | Neovim (LazyVim) configuration |
| `.config/tmux`, `.config/zsh`, `.config/starship.toml` | Shell, prompt, and multiplexer configurations |
| `.config/yazi`, `.config/btop`, `.config/fastfetch`, `.config/lazygit`, `.config/zed`, `.config/gitconfig` | CLI, editor, and Git tool configurations |

See the component READMEs for deeper details:
- [`.config/hypr/README.md`](.config/hypr/README.md)
- [`.config/qml/README.md`](.config/qml/README.md)
- [`.config/clockwork/README.md`](.config/clockwork/README.md)

## Packages and dependencies

These commands target Arch Linux. Package names may differ on other distributions. See the [ArchWiki Hyprland page](https://wiki.archlinux.org/title/Hyprland) and [Quickshell package page](https://archlinux.org/packages/extra/x86_64/quickshell/) for details.

### Core desktop & Tide Island runtime

```sh
sudo pacman -Syu
sudo pacman -S hyprland quickshell sddm ghostty nautilus \
  xdg-desktop-portal xdg-desktop-portal-hyprland xdg-desktop-portal-gtk xdg-utils \
  pipewire wireplumber pipewire-pulse libpulse dbus systemd polkit \
  qt6-base qt6-declarative qt6-websockets qt6-5compat qt6-wayland qt6-connectivity qt6-svg qt6ct \
  brightnessctl upower bluez bluez-utils cliphist wl-clipboard python hyprcursor networkmanager
```

- **Hyprland 0.55+** is required for the Lua configuration API.
- **Quickshell 0.3.0+** is required by Tide Island (for `BackgroundEffect` blur and QML runtime).
- **SDDM (Qt6)** is optional if you use another display manager or launch Hyprland from a TTY.
- **Terminal & file manager:** Hyprland automatically selects the first installed tool (`ghostty` → `kitty` → `alacritty` → `foot` → `wezterm` → `xterm`, and `nautilus` → `thunar` → `dolphin` → `pcmanfm` → `nemo`).
- **NetworkManager** provides Wi-Fi controls (`nmcli`). Enable it if you use it:

  ```sh
  sudo systemctl enable --now NetworkManager
  ```

### Build tools (when building Tide Island from `.config/qml`)

```sh
sudo pacman -S base-devel cmake ninja git pkgconf python dbus
```

### Optional tools

```sh
sudo pacman -S awww hyprshot satty grim slurp playerctl hyprsunset cava \
  imagemagick python-pywal fcitx5 hypridle hyprpolkitagent \
  power-profiles-daemon zenity spotify
```

Other optional integrations supported by Tide Island include `iwd`, `swaync`, `tlp`, and `spicetify-cli` (for Spotify Liked Songs via `tide-island-spotify-setup`).

## Install with the scripts

Clone the repository and run `install.sh` as your **regular desktop user** (not root; sub-installers prompt for `sudo` when needed):

```sh
git clone https://github.com/tmcuong-tech/dotfiles.git
cd dotfiles
chmod +x install.sh uninstall.sh
./install.sh
```

What `install.sh` does:
1. Copies user configurations from `.config/` into `~/.config/` (skipping `qml` and `clockwork`, which install to system paths).
2. Backs up any existing matching entries as `name_DD_MM_YYYY_HH_MM_SS.bak` before replacing them, and preserves `~/.config/hypr/custom/` local overrides if present.
3. Builds and installs **Tide Island** from `.config/qml` to `/usr` with `--no-service` (since `.config/hypr/modules/autostart.lua` starts `tide-island` directly).
   - On Arch-based systems, `--skip-deps` is passed automatically because dependencies are installed via `pacman`.
   - If `tide-island` is already installed via `pacman`/AUR, the source build is skipped unless `--force-tide` is given.
4. Installs and applies the **Orbital SDDM theme** from `.config/clockwork` to `/usr/share/sddm/themes/orbital` and writes `/etc/sddm.conf.d/10-theme.conf`.

### Installer options

| Option | Description |
|---|---|
| `--skip-tide` | Skip building/installing Tide Island |
| `--skip-sddm` | Skip installing the Orbital SDDM theme |
| `--skip-deps` | Skip distro dependency installation in `.config/qml/install.sh` |
| `--force-tide` | Pass `--force` to `.config/qml/install.sh` (overwrite package conflicts) |
| `-n, --dry-run` | Preview actions without changing the system |
| `-y, --yes` | Skip confirmation prompts where supported |
| `-h, --help` | Show usage help |

> [!TIP]
> If `tide-island.service` was previously enabled, disable it so Tide Island is not started twice alongside `hypr/modules/autostart.lua`:
>
> ```sh
> systemctl --user disable --now tide-island.service
> ```

Log out or reboot after installation to apply the full setup.

## Uninstall

```sh
./uninstall.sh
```

What `uninstall.sh` does:
1. Backs up each managed entry currently in `~/.config/` (as `name_DD_MM_YYYY_HH_MM_SS.bak`), removes it, and restores the latest previous matching `.bak` backup if one exists.
2. Runs `.config/qml/install.sh --uninstall` if a source-install manifest exists at `/var/lib/tide-island/install-manifest.txt` (leaves Quickshell and distro packages installed).
3. Runs `.config/clockwork/uninstall.sh --yes` to remove the Orbital SDDM theme and its `10-theme.conf` selection.

Supports `--skip-tide`, `--skip-sddm`, `-n, --dry-run`, `-y, --yes`, and `-h, --help`. It does not remove distro packages or disable system services like SDDM or NetworkManager.

## Manual installation

1. Install the packages listed above.
2. Back up any existing configs you want to keep, then copy the user configs (excluding `qml` and `clockwork`):

   ```sh
   mkdir -p ~/.config
   for item in .config/*; do
     name="$(basename "$item")"
     [[ "$name" == "qml" || "$name" == "clockwork" ]] && continue
     cp -a "$item" ~/.config/
   done
   ```

3. Install **Tide Island** either from AUR or from `.config/qml`:

   ```sh
   # Option A: AUR (Arch Linux)
   yay -S tide-island

   # Option B: Source in this repository (pass --skip-deps on Arch)
   bash .config/qml/install.sh --no-service --skip-deps
   ```

   Because `.config/hypr/modules/autostart.lua` launches `tide-island` directly, do **not** enable `tide-island.service` at the same time.

4. *(Optional)* Install and select the **Orbital SDDM theme**:

   ```sh
   bash .config/clockwork/install.sh --apply
   sudo systemctl enable sddm
   ```

   Enable only one display manager. See the [ArchWiki SDDM page](https://wiki.archlinux.org/title/SDDM) for setup and troubleshooting.

5. Set a default browser (replace with a desktop entry installed on your system):

   ```sh
   xdg-settings set default-web-browser firefox.desktop
   ```

6. For machine-specific Hyprland tweaks (monitors, keyboard layout, extra binds), create override files under `~/.config/hypr/custom/<module>.lua` instead of editing the base modules.

## Keymap

`SUPER` is the Windows/Super key. These bindings come from `.config/hypr/modules/keybinds.lua`. Tide Island IPC bindings live in the marked managed block and can be customized from **Tide Island Settings → Shortcut** (`tide-island-config-app`).

### Applications and windows

| Shortcut | Action |
|---|---|
| `SUPER + Return` | Open terminal (`ghostty` → `kitty` → `alacritty` → …) |
| `SUPER + E` | Open file manager (`nautilus` → `thunar` → `dolphin` → …) |
| `SUPER + B` | Open XDG default browser |
| `SUPER + Q` | Close focused window |
| `SUPER + F` | Toggle fullscreen |
| `SUPER + V` | Toggle floating |
| `SUPER + M` | Exit Hyprland (`hyprshutdown` if installed, else exit) |
| `SUPER + SHIFT + S` | Region screenshot (`hyprshot` or `grim` + `slurp`) |
| `Print` | Output screenshot (`hyprshot` or `grim`) |
| `SUPER + Arrow` or `SUPER + H/J/K/L` | Focus window in direction |
| `SUPER + SHIFT + Arrow` or `SUPER + SHIFT + H/J/K/L` | Swap window in direction |
| `SUPER + ALT + Arrow` or `SUPER + ALT + H/J/K/L` | Resize focused window |
| `SUPER + Left mouse button` drag | Move window |
| `SUPER + Right mouse button` drag | Resize window |

### Workspaces

| Shortcut | Action |
|---|---|
| `SUPER + 1` … `SUPER + 9`, `SUPER + 0` | Switch to workspace 1–10 |
| `SUPER + SHIFT + 1` … `SUPER + SHIFT + 0` | Move focused window to workspace 1–10 |
| `SUPER + CTRL + Right` / `SUPER + CTRL + L` | Next workspace (`r+1`) |
| `SUPER + CTRL + Left` / `SUPER + CTRL + H` | Previous workspace (`r-1`) |
| `SUPER + CTRL + SHIFT + Right` / `… + L` | Move window to next workspace |
| `SUPER + CTRL + SHIFT + Left` / `… + H` | Move window to previous workspace |
| `SUPER + Mouse wheel` | Cycle existing workspaces |
| 3-finger horizontal swipe | Switch workspace |

### Tide Island

| Shortcut | Action |
|---|---|
| `SUPER + Tab` | Toggle workspace overview |
| `SUPER + [` / `SUPER + ]` | Previous / next island page |
| `SUPER + D` | Show clock |
| `SUPER + T` | Show timer |
| `SUPER + SHIFT + M` | Toggle music player |
| `SUPER + C` | Toggle control center |
| `SUPER + P` | Toggle power menu |
| `SUPER + Escape` | Lock screen |
| `SUPER + N` | Toggle notification center |
| `SUPER + W` | Toggle wallpaper picker |
| `SUPER + /` | Toggle application launcher |
| `SUPER + O` | Toggle file shelf |
| `SUPER + SHIFT + V` | Toggle clipboard history |
| `SUPER + SHIFT + E` | Toggle weather |
| `SUPER + SHIFT + C` | Toggle calendar |
| `SUPER + SHIFT + F` | Show or hide the island |

### Media and hardware keys

All media, volume, and brightness keys remain active while the screen is locked.

| Key | Action |
|---|---|
| `XF86AudioRaiseVolume` / `XF86AudioLowerVolume` | Raise / lower output volume by 5% (`wpctl`) |
| `XF86AudioMute` / `XF86AudioMicMute` | Toggle output / microphone mute (`wpctl`) |
| `XF86MonBrightnessUp` / `XF86MonBrightnessDown` | Raise / lower display brightness by 5% (`brightnessctl`) |
| `XF86AudioPlay` / `XF86AudioPause` | Play or pause media (`playerctl`) |
| `XF86AudioNext` / `XF86AudioPrev` | Next / previous track (`playerctl`) |

## Notes

- This is a personal Arch Linux setup; review the configurations before applying them on another machine.
- Use `~/.config/hypr/custom/<module>.lua` for machine-local overrides (monitors, input, env, keybinds, etc.).
- Note that `.config/gitconfig/.gitconfig` contains personal Git settings; review it before linking it as `~/.gitconfig`.
- `.config/qml` is the Tide Island source tree (its `IslandBackend` C++ module must be built via `.config/qml/install.sh` or installed from the AUR — copying raw QML files alone is not enough).
