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

- **Yazi**: 26.x or newer (this config uses the `%s` / `%s1` / `%d1` placeholders; older versions use `$1` / `$@`)
- **Editor:** `nvim` (or set `$EDITOR` to any editor)
- **Font:** [JetBrainsMono Nerd Font](https://nerdfonts.com) *(Required for icons and glyphs to render properly)*
- **Linux:** `xdg-utils` (`xdg-open`), plus optional `imv`, `zathura`, `mpv` *(the config falls back to `xdg-open` when these are missing)*
- **macOS:** uses the built-in `open` command (optional `mpv` for video)
- **Optional Dependencies** *(Recommended for full preview & archive support)*:
  - `ffmpeg`, `7zip`, `jq`, `poppler`, `fd`, `ripgrep`, `fzf`, `zoxide`, `imagemagick`

## New machine / portability

The config contains no absolute machine paths. On a fresh machine, either copy the whole folder (it includes `plugins/` and `flavors/`):

```bash
cp -r /path/to/yazi ~/.config/yazi
```

or copy only the config files (`init.lua`, `keymap.toml`, `theme.toml`, `yazi.toml`, `package.toml`) and restore the plugins/flavor with:

```bash
ya pkg install
```

`ya pkg install` needs network access once; the pinned revisions/hashes are in `package.toml`.

---

## Installation

### 1. Install Dependencies

Before installing Yazi, install the required dependencies for fast searching, archive extraction, and media previews:

**Ubuntu / Debian:**
```bash
sudo apt update
sudo apt install -y ffmpeg 7zip jq poppler-utils fd-find ripgrep fzf zoxide imagemagick
```

**Arch Linux / EndeavourOS / CachyOS:**
```bash
sudo pacman -S ffmpeg 7zip jq poppler fd ripgrep fzf zoxide imagemagick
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
sudo pacman -S yazi

# yay (Latest nightly build from AUR)
yay -S yazi-git

# paru (Latest nightly build from AUR)
paru -S yazi-git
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
