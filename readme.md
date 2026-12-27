# Personal Linux Dotfiles

My personal desktop and terminal setup, built mainly for Arch Linux and Hyprland. It includes a Hyprland Lua configuration, Tide Island (a Quickshell desktop shell), terminal and shell configs, and assorted command-line tools.

> **Personal setup:** this repository is customized for my machines and preferences. Hardware, display layouts, package availability, login managers, and desktop behavior vary, so it may not work completely out of the box on another computer. Review the configuration and adapt the machine-specific settings before using it.

## Repository layout

```text
.
├── readme.md
└── .config/
    ├── alacritty/       # Alacritty terminal and themes
    ├── btop/            # System monitor
    ├── clockwork/       # Orbital SDDM login theme and installer scripts
    ├── fastfetch/       # System information display
    ├── ghostty/         # Ghostty terminal
    ├── gitconfig/       # Git preferences
    ├── hypr/            # Modular Hyprland Lua configuration and keybinds
    ├── kitty/           # Kitty terminal
    ├── lazygit/         # Lazygit
    ├── nvim/            # Neovim / LazyVim configuration
    ├── qml/             # Tide Island Quickshell source, backend, and installer
    ├── starship.toml    # Starship prompt
    ├── tmux/            # tmux config, scripts, and plugin setup
    ├── yazi/            # Yazi terminal file manager
    ├── zed/             # Zed editor
    └── zsh/             # Zsh config, aliases, and plugin bootstrap
```

## Applications and packages

The commands below target Arch Linux. Install only the terminal or editor alternatives you want; the Hyprland config currently launches **Ghostty**, **Nautilus**, and `hyprshot` by default. `Super+B` opens the system's default browser.

### Core desktop

```sh
sudo pacman -Syu
sudo pacman -S --needed \
  hyprland xdg-desktop-portal xdg-desktop-portal-hyprland xdg-desktop-portal-gtk xdg-utils \
  quickshell ghostty nautilus \
  qt6-base qt6-declarative qt6-websockets qt6-5compat qt6-wayland qt6-connectivity qt6-svg qt6ct \
  pipewire wireplumber pipewire-pulse \
  brightnessctl upower bluez bluez-utils blueman networkmanager \
  polkit cliphist wl-clipboard python hyprcursor
```

`quickshell` is the runtime for Tide Island. The repository also contains Tide Island source under `.config/qml`; see [Tide Island setup](#tide-island-quickshell) for installing that version. The Lua Hyprland config requires a recent Hyprland release with the Lua API (0.55+).

### Desktop helpers and Bluetooth

```sh
sudo pacman -S --needed hyprshot hyprsunset brightnessctl wl-clipboard cliphist satty grim slurp playerctl cava \
  hypridle hyprpolkitagent power-profiles-daemon zenity imagemagick python-pywal
```

The wallpaper autostart checks for `awww-daemon`, then `swww-daemon`. Install `awww` from an enabled repository or AUR helper, for example:

```sh
yay -S awww
```

For Bluetooth settings, install and start BlueZ and use Blueman as the graphical manager:

```sh
sudo systemctl enable --now bluetooth
blueman-manager
```

For Wi-Fi controls, enable NetworkManager:

```sh
sudo systemctl enable --now NetworkManager
```

### Terminal, shell, and command-line tools

```sh
sudo pacman -S --needed \
  zsh tmux neovim git fzf fd ripgrep eza bat zoxide starship \
  lazygit yazi btop fastfetch tree curl wget unzip base-devel cmake ninja pkgconf
```

Install the **JetBrainsMono Nerd Font** for terminal glyphs and icons:

```sh
sudo pacman -S --needed ttf-jetbrains-mono-nerd
```

Ghostty is the configured default terminal. Kitty and Alacritty configurations are also included as alternatives. The Zsh config bootstraps its plugins on first launch; tmux uses TPM, described below.

### Editors and optional applications

```sh
sudo pacman -S --needed firefox mpv
```

Install Zed and Spotify from a repository or AUR helper if you use them. Install your preferred browser and set it as the XDG default. Zed is configured in this repo; Neovim is configured with LazyVim. Spotify is only needed for Spotify integration, and Tide Island's liked-song bridge additionally uses Spicetify.

### SDDM login manager and theme

SDDM is optional. If you use it, install the Qt6 theme dependencies and SDDM:

```sh
sudo pacman -S --needed sddm qt6-declarative qt6-5compat qt6-svg
```

Only enable one display manager. The included Orbital theme is installed from this repository in the manual setup below.

## Manual setup

Clone the repository somewhere under your home directory:

```sh
git clone https://github.com/tmcuong-tech/dotfiles.git ~/dotfiles
cd ~/dotfiles
```

Back up any existing configurations first. Then copy the selected config directories into `~/.config`. This copies the files without relying on a repository-level installer:

```sh
mkdir -p ~/.config
cp -a .config/* ~/.config/
```

If you prefer symlinks so edits in the checkout apply immediately, link only the configurations you want. Example:

```sh
ln -sfn ~/dotfiles/.config/hypr ~/.config/hypr
ln -sfn ~/dotfiles/.config/zsh ~/.config/zsh
ln -sfn ~/dotfiles/.config/tmux ~/.config/tmux
```

### Hyprland

1. Install the packages above and copy or link `.config/hypr` to `~/.config/hypr`.
2. Start Hyprland using `~/.config/hypr/hyprland.lua` as its configuration. The setup uses the Hyprland Lua API.
3. Update terminal, file manager, browser, and screenshot commands in `~/.config/hypr/modules/programs.lua` if your applications differ.
4. Add machine-specific monitor, keyboard, environment, or program settings under `~/.config/hypr/custom/`. For example, `custom/monitors.lua` or `custom/input.lua`. The base configuration loads matching custom modules after the defaults.
5. Make sure a wallpaper daemon is installed (`awww` or `swww`). Hyprland autostart starts whichever it finds.

### Tide Island (Quickshell)

Install the Tide Island source included in this repository. Run as your regular desktop user; it requests elevated privileges when needed:

```sh
bash .config/qml/install.sh --skip-deps
```

On Arch, install the dependencies first with the package commands above. To install without enabling its systemd user service, use:

```sh
bash .config/qml/install.sh --skip-deps --no-service
```

The current Hyprland autostart starts `tide-island.service`, so use the normal service-enabled install or adjust `~/.config/hypr/modules/autostart.lua` if you choose `--no-service`. Do not configure two startup methods at once. Tide Island settings can be opened with:

```sh
tide-island-config-app
```

### Zsh

Zsh must be told to load its configuration from `~/.config/zsh`. Add this line to `~/.zshenv` (create the file if needed), then set Zsh as the login shell and prepare its state directories:

```sh
echo 'export ZDOTDIR="$HOME/.config/zsh"' >> ~/.zshenv
chsh -s "$(command -v zsh)"
mkdir -p ~/.local/state/zsh ~/.cache/zsh
```

Log out and back in, or start a new login session. The config sets up Zsh plugin dependencies on first use. See `.config/zsh/README.md` for shell shortcuts and aliases.

### tmux and TPM

Install TPM into the path expected by this config, start tmux, then install plugins with `Ctrl+A` followed by `Shift+I`:

```sh
git clone https://github.com/tmux-plugins/tpm ~/.config/tmux/plugins/tpm
tmux
```

The tmux prefix is `Ctrl+A`. `.config/tmux/README.md` documents its pane, window, and popup bindings.

### Orbital SDDM theme

Install and select the included theme:

```sh
bash .config/clockwork/install.sh --apply
sudo systemctl enable sddm
```

Enable SDDM only if you intend to use it as your display manager. The install script writes `/etc/sddm.conf.d/10-theme.conf` to select the `orbital` theme.

### Defaults and first launch

Set your browser's desktop entry as the XDG default, adjusting the name if needed:

```sh
xdg-settings set default-web-browser firefox.desktop
```

Log out and start a Hyprland session. Check that your portal, audio, Bluetooth, Wi-Fi, and display-manager services match your system. For component-specific settings, see the READMEs in `.config/hypr`, `.config/qml`, `.config/clockwork`, `.config/tmux`, `.config/zsh`, and `.config/nvim`.

## Hyprland keymap

`Super` means the Windows/Super key.

### Windows and applications

| Shortcut | Action |
|---|---|
| `Super + Enter` | Open Ghostty terminal |
| `Super + E` | Open Nautilus |
| `Super + B` | Open default browser |
| `Super + Q` | Close focused window |
| `Super + F` | Toggle fullscreen |
| `Super + V` | Toggle floating |
| `Super + M` | Exit Hyprland |
| `Super + Shift + S` | Region screenshot (`hyprshot`) |
| `Print` | Output screenshot (`hyprshot`) |
| `Super + Arrow` or `Super + H/J/K/L` | Focus window in direction |
| `Super + Shift + Arrow` or `Super + Shift + H/J/K/L` | Swap window in direction |
| `Super + Alt + Arrow` or `Super + Alt + H/J/K/L` | Resize focused window |
| `Super + left mouse drag` | Move window |
| `Super + right mouse drag` | Resize window |

### Workspaces

| Shortcut | Action |
|---|---|
| `Super + 1` … `Super + 0` | Switch to workspaces 1–10 |
| `Super + Shift + 1` … `Super + Shift + 0` | Move focused window to workspaces 1–10 |
| `Super + Ctrl + Right/L` | Next workspace |
| `Super + Ctrl + Left/H` | Previous workspace |
| `Super + Ctrl + Shift + Right/L` | Move window to next workspace |
| `Super + Ctrl + Shift + Left/H` | Move window to previous workspace |
| `Super + mouse wheel` | Cycle workspaces |
| Three-finger horizontal swipe | Switch workspace |

### Tide Island

| Shortcut | Action |
|---|---|
| `Super + Tab` | Workspace overview |
| `Super + [` / `Super + ]` | Previous / next island page |
| `Super + D` / `Super + T` | Clock / timer |
| `Super + Shift + M` | Music player |
| `Super + C` / `Super + P` | Control center / power menu |
| `Super + Escape` | Lock screen |
| `Super + N` / `Super + W` | Notifications / wallpaper picker |
| `Super + /` / `Super + O` | Application launcher / file shelf |
| `Super + Shift + V` | Clipboard history |
| `Super + Shift + E` / `Super + Shift + C` | Weather / calendar |
| `Super + Shift + F` | Show or hide Tide Island |

### Media and hardware keys

| Key | Action |
|---|---|
| `XF86AudioRaiseVolume` / `XF86AudioLowerVolume` | Raise / lower volume |
| `XF86AudioMute` / `XF86AudioMicMute` | Mute output / microphone |
| `XF86MonBrightnessUp` / `XF86MonBrightnessDown` | Raise / lower brightness |
| `XF86AudioPlay` / `XF86AudioPause` | Play / pause media |
| `XF86AudioNext` / `XF86AudioPrev` | Next / previous track |

Volume and brightness bindings use `wpctl` and `brightnessctl`; media bindings use `playerctl`.

## Notes

- This is a personal configuration repo. It may need changes for different hardware, monitor layouts, keyboard layouts, distributions, package versions, or installed applications.
- Review the files before applying them. In particular, check `.config/hypr/modules/monitors.lua`, `.config/hypr/modules/input.lua`, and `.config/hypr/modules/programs.lua`.
- `.config/gitconfig/.gitconfig` contains personal Git preferences. Review it before using it as `~/.gitconfig`.
