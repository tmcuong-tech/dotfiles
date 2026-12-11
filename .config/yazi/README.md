# Yazi Configuration

## File Structure

```text
~/.config/yazi/
 ├╴ README.md
 ├╴ init.lua
 ├╴ keymap.toml
 ├╴ package.toml
 ├╴ theme.toml
 └╴ yazi.toml
```

## Requirements

- **Yazi**: [Yazi Terminal File Manager](https://github.io)
- **Font**: [JetBrainsMono Nerd Font](https://www.nerdfonts.com) *(Required for icons and glyphs to render properly)*
- **File Openers** *(Configured in `yazi.toml` for Wayland/Niri)*:
  - `nvim` *(Text & code editing)*
  - `imv` *(Image viewer)*
  - `mpv` *(Audio & video player)*
  - `zathura` + `zathura-pdf-mupdf` *(PDF document viewer)*
  - `xdg-utils` *(Fallback desktop opener)*
- **Optional Dependencies** *(Recommended for full preview & archive support)*:
  - `ffmpeg`, `7zip`, `jq`, `poppler`, `fd`, `ripgrep`, `fzf`, `zoxide`, `imagemagick`

---

## Installation

### 1. Install Dependencies & File Openers

Before using Yazi on Wayland/Niri, install the required CLI tools for fast searching, archive extraction, media previews, and GUI file openers:

**Ubuntu / Debian:**
```bash
sudo apt update
sudo apt install -y ffmpeg 7zip jq poppler-utils fd-find ripgrep fzf zoxide imagemagick imv mpv zathura zathura-pdf-poppler xdg-utils
```

**Arch Linux / EndeavourOS / CachyOS:**
```bash
sudo pacman -S --needed ffmpeg 7zip jq poppler fd ripgrep fzf zoxide imagemagick imv mpv zathura zathura-pdf-mupdf xdg-utils
```

### 2. Install Yazi

**Ubuntu / Debian:**
*(Install via `cargo` or Homebrew, or download pre-built binaries from GitHub Releases)*
```bash
# Option 1: Install via Cargo (Rust)
cargo install --locked yazi-fm yazi-cli

# Option 2: Install via Homebrew
brew install yazi
```

**Arch Linux:**
```bash
# pacman (Official repository)
sudo pacman -S --needed yazi

# yay (Latest nightly build from AUR)
yay -S --needed yazi-git

# paru (Latest nightly build from AUR)
paru -S --needed yazi-git
```

### 3. Apply Configuration

Back up your existing configuration (if any) and copy all files from this repository into `~/.config/yazi/`:

```bash
# Backup existing configuration
mv ~/.config/yazi ~/.config/yazi.bak

# Create directory and copy files into ~/.config/yazi
mkdir -p ~/.config/yazi
cp -r ./* ~/.config/yazi/
```

### 4. Install Theme & Plugins

Run Yazi's package manager `ya` to automatically download the **Gruvbox Dark** theme and all plugins declared in `package.toml`:

```bash
ya pkg install
```

*(To update all packages later, run: `ya pkg upgrade`)*

---

## File Openers (`yazi.toml`)

Custom openers configured with `orphan = true` so GUI applications stay open on Wayland/Niri even if the Yazi terminal is closed:

| File Type | Opener | Application |
| :--- | :--- | :--- |
| Text, Code, JSON | `edit` | `nvim` (in-terminal) |
| Images (`image/*`) | `view` | `imv` |
| Audio & Video | `play` | `mpv` |
| PDF (`application/pdf`) | `pdf` | `zathura` |
| Archives (`zip`, `7z`, `tar`, etc.) | `extract` | `ya pub extract` |
| Other Files | `open` | `xdg-open` |

---

## Installed Packages (`package.toml`)

- **Theme (Flavor):** `bennyyip/gruvbox-dark`
- **Statusline:** `imsi32/yatline` *(Customized with Gruvbox Dark palette in `init.lua`)*
- **UI Border:** `yazi-rs/plugins:full-border`
- **Git Integration:** `yazi-rs/plugins:git`
- **Navigation:** `yazi-rs/plugins:smart-enter`
- **Permissions:** `yazi-rs/plugins:chmod`

---

## Keymap

### Custom Keybindings (`keymap.toml`)

| Keybinding | Command / Plugin | Description |
| :--- | :--- | :--- |
| `l` or `Enter` | `smart-enter` | Enter directory if hovered, or open file |
| `c` + `m` | `chmod` | Change permissions (`chmod`) of selected files |
| `g` + `c` | `cd ~/.config` | Jump directly to the `~/.config` directory |

### Essential Default Keybindings

| Keybinding | Description |
| :--- | :--- |
| `j` / `k` / `h` | Move down / move up / go back to parent directory |
| `Space` | Select / deselect file or directory |
| `v` | Enter visual selection mode |
| `y` / `x` / `p` | Yank (copy) / Cut / Paste |
| `d` / `D` | Move to trash / Permanently delete |
| `r` / `a` | Rename / Create new file or directory |
| `/` / `f` / `z` | Search / Filter list / Jump to directory via `zoxide` |
| `.` | Toggle hidden files (dotfiles) |
| `t` / `1`..`9` | Open new tab / Switch between tabs |
| `~` or `F1` | Open full keybinding help menu |
| `q` | Quit Yazi |
