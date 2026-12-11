# Wallpaper Picker for Niri (Rofi + awww/swww)

## Features

- **Visual 3×3 Thumbnail Grid**: Displays all wallpapers in a clean Rofi grid with real-time filename search (`-i` case-insensitive).
- **3 Randomized Transition Animations**: Every wallpaper change randomly selects one of three transition styles:
  1. `wipe` — Straight wipe from random screen edges or corners (`0°` to `315°`).
  2. `grow` — Circular expansion from random screen corners or points.
  3. `center` — Circular expansion strictly from the exact center of the screen.
- **Automatic Niri Overview Sync**: Generates a blurred copy (`~/.cache/overview_wallpaper.png`) via ImageMagick and updates `swaybg` in real time so your Niri Overview (`Super + O`) always matches your active desktop wallpaper.
- **Startup Persistence**: Saves the last selected wallpaper path to `~/.cache/current_wallpaper` and automatically restores both the desktop wallpaper and Overview backdrop on login.
- **Backward Compatibility**: Automatically detects whether `awww` (new) or `swww` (legacy) is installed on your system.

---

## Directory Structure

```text
~/.local/bin/
└── wallpaper-picker.sh              # Main wallpaper selector & transition script

~/.config/niri/conf.d/
├── 01-startup.kdl                   # Autostart wallpaper daemons & restore cache
├── 05-rules.kdl                     # Layer rule to place swaybg inside Niri Overview
└── 06-binds.kdl                     # Keybinding configuration (Mod + W)

~/.cache/
├── current_wallpaper                # Stores the path of the active wallpaper
└── overview_wallpaper.png           # Auto-generated blurred image for Overview mode

~/Pictures/Wallpapers/Wallpapers/    # Default directory for storing your wallpapers
```

---

## Requirements

| Package | Role |
| :--- | :--- |
| `rofi` | Displays the searchable 3×3 thumbnail grid menu |
| `awww` (or `swww`) | Renders the main desktop wallpaper with smooth transitions |
| `swaybg` | Renders the static backdrop layer for Niri's Overview mode |
| `imagemagick` | Generates the blurred version (`magick`) for the Overview backdrop |
| `ttf-jetbrains-mono-nerd` | *(Optional)* Renders the search icon (``) inside the Rofi prompt |

---

## Installation Commands

Run the following commands in your terminal to install dependencies, create directories, and enable the script on **Arch Linux**:

### 1. Install Dependencies
```bash
sudo pacman -S --needed rofi awww swaybg imagemagick ttf-jetbrains-mono-nerd
```

### 2. Set Up Directories & Permissions
```bash
# Create script, cache, and wallpaper directories
mkdir -p ~/.local/bin ~/.cache ~/Pictures/Wallpapers/Wallpapers

# (Optional) Symlink awww to swww for backward compatibility
sudo ln -sf /usr/bin/awww /usr/bin/swww && sudo ln -sf /usr/bin/awww-daemon /usr/bin/swww-daemon

# Make the wallpaper picker script executable
chmod +x ~/.local/bin/wallpaper-picker.sh
```
*(Place your `.jpg`, `.jpeg`, `.png`, `.webp`, or `.gif` images inside `~/Pictures/Wallpapers/Wallpapers/`).*

### 3. Validate & Start Daemons
```bash
# Validate Niri configuration syntax
niri validate

# Start the wallpaper daemon immediately (no reboot required)
awww-daemon &
```

---

## Niri Configuration Setup

### 1. Place `swaybg` into Overview Backdrop (`~/.config/niri/conf.d/05-rules.kdl`)
Add the following `layer-rule` so Niri places `swaybg` behind your workspaces in Overview mode instead of a solid gray background:

```kdl
layer-rule {
    match namespace="^wallpaper\$"
    place-within-backdrop true
}
```

### 2. Restore Wallpapers on Startup (`~/.config/niri/conf.d/01-startup.kdl`)
Add these lines to automatically start the daemon and restore your last selected wallpaper + blurred Overview backdrop upon login:

```kdl
spawn-at-startup "awww-daemon"
spawn-sh-at-startup "[ -f ~/.cache/current_wallpaper ] && awww img \"\$(cat ~/.cache/current_wallpaper)\""
spawn-sh-at-startup "[ -f ~/.cache/overview_wallpaper.png ] && swaybg -i ~/.cache/overview_wallpaper.png -m fill"
```

### 3. Bind Shortcut (`~/.config/niri/conf.d/06-binds.kdl`)
Add the keybinding inside the `binds { ... }` block:

```kdl
binds {
    Mod+W hotkey-overlay-title="Open Wallpaper Picker" { spawn-sh "~/.local/bin/wallpaper-picker.sh"; }
}
```

---

## Keymap & Usage

| Keybind / Input | Action |
| :--- | :--- |
| **`Super + W`** | Open the Rofi wallpaper picker popup |
| **Type any text** | Filter wallpapers by filename in real time |
| **Arrow Keys** | Navigate across the 3×3 wallpaper thumbnail grid |
| **`Enter`** | Apply the selected wallpaper with a random transition & sync Overview |
| **`Esc`** | Close the wallpaper picker without changing the wallpaper |
| **`Super + O`** | Open Niri Overview mode to view the synced blurred backdrop |

---

## Customization

You can easily adjust the behavior by editing variables at the top of `~/.local/bin/wallpaper-picker.sh`:

- **Change Wallpaper Folder**: Edit `WALL_DIR="$HOME/Pictures/Wallpapers/Wallpapers"` to point to your custom image directory.
- **Adjust Overview Blur Strength**: Change `-blur 0x15` in `magick "$FULL_PATH" -blur 0x15 "$OVERVIEW_WALL"` (e.g., `0x8` for lighter blur, `0x25` for heavier blur).
- **Disable Overview Blur**: Remove the `magick` line and pass `"$FULL_PATH"` directly to `swaybg -i "$FULL_PATH" -m fill &`.
- **Change Transition Speed**: Modify `--transition-duration 1.2` (in seconds) and `--transition-fps 60`.
