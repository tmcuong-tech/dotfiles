#!/usr/bin/env bash

# Directory containing your wallpapers
WALL_DIR="$HOME/Pictures/Wallpapers/Wallpapers"
CACHE_WALL="$HOME/.cache/current_wallpaper"
OVERVIEW_WALL="$HOME/.cache/overview_wallpaper.png"

mkdir -p "$WALL_DIR" "$HOME/.cache"

# 1. Open Rofi wallpaper selector with thumbnail previews and search bar
SELECTED=$(find "$WALL_DIR" -maxdepth 2 -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" -o -iname "*.gif" \) | sort | while read -r img; do
  echo -en "$(basename "$img")\0icon\x1f$img\n"
done | rofi -dmenu -i -p "  Wallpaper" -show-icons -theme-str '
    window { width: 680px; }
    inputbar { enabled: true; }
    entry { placeholder: "Search wallpapers..."; }
    listview { columns: 3; lines: 3; spacing: 12px; }
    element { orientation: vertical; padding: 10px; border-radius: 12px; }
    element-icon { size: 130px; }
    element-text { horizontal-align: 0.5; }
')

# 2. If an image is selected, apply it to both Desktop and Overview backdrop
if [ -n "$SELECTED" ]; then
  FULL_PATH=$(find "$WALL_DIR" -maxdepth 2 -type f -name "$SELECTED" | head -n 1)

  # Detect whether awww (new) or swww (legacy/symlink) is available
  if command -v awww &>/dev/null; then
    CMD="awww"
    DAEMON="awww-daemon"
  else
    CMD="swww"
    DAEMON="swww-daemon"
  fi

  # Ensure the wallpaper daemon is running in the background
  pgrep -x "$DAEMON" >/dev/null || "$DAEMON" &

  # Random choice between 3 transition styles:
  # 0: Straight wipe (edges/corners)
  # 1: Circular grow (random corners/points)
  # 2: Circular expand strictly from exact screen center
  CHOICE=$((RANDOM % 3))

  case $CHOICE in
  0)
    ANGLES=(0 45 90 135 180 225 270 315)
    RANDOM_ANGLE=${ANGLES[$((RANDOM % ${#ANGLES[@]}))]}

    "$CMD" img "$FULL_PATH" \
      --transition-type wipe \
      --transition-angle "$RANDOM_ANGLE" \
      --transition-step 90 \
      --transition-fps 60 \
      --transition-duration 1.2
    ;;
  1)
    POSITIONS=("0.0,0.0" "1.0,0.0" "0.0,1.0" "1.0,1.0" "0.25,0.25" "0.75,0.75")
    RANDOM_POS=${POSITIONS[$((RANDOM % ${#POSITIONS[@]}))]}

    "$CMD" img "$FULL_PATH" \
      --transition-type grow \
      --transition-pos "$RANDOM_POS" \
      --transition-step 90 \
      --transition-fps 60 \
      --transition-duration 1.2
    ;;
  2)
    "$CMD" img "$FULL_PATH" \
      --transition-type center \
      --transition-step 90 \
      --transition-fps 60 \
      --transition-duration 1.2
    ;;
  esac

  # Save the current wallpaper path for startup persistence
  echo "$FULL_PATH" >"$CACHE_WALL"

  # Generate a blurred copy for the Niri Overview backdrop and update swaybg
  magick "$FULL_PATH" -blur 0x15 "$OVERVIEW_WALL"
  pkill -x swaybg
  swaybg -i "$OVERVIEW_WALL" -m fill &
fi
