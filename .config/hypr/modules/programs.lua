-- Launcher commands try user overrides first, then common applications.
return {
	terminal = [[
for app in "${TERMINAL:-}" kitty foot alacritty wezterm ghostty konsole gnome-terminal xterm; do
    [ -n "$app" ] || continue
    command -v "$app" >/dev/null 2>&1 && exec "$app"
done
echo "No supported terminal emulator is installed" >&2]],
	fileManager = [[
for app in "${FILE_MANAGER:-}" dolphin thunar nautilus nemo pcmanfm; do
    [ -n "$app" ] || continue
    command -v "$app" >/dev/null 2>&1 && exec "$app"
done
if command -v xdg-open >/dev/null 2>&1; then exec xdg-open "${HOME:-.}"; fi
echo "No supported file manager is installed" >&2]],
	menu = [[
if [ -n "${APP_LAUNCHER:-}" ] && command -v "$APP_LAUNCHER" >/dev/null 2>&1; then exec "$APP_LAUNCHER"; fi
if command -v hyprlauncher >/dev/null 2>&1; then exec hyprlauncher; fi
if command -v wofi >/dev/null 2>&1; then exec wofi --show drun; fi
if command -v rofi >/dev/null 2>&1; then exec rofi -show drun; fi
if command -v fuzzel >/dev/null 2>&1; then exec fuzzel; fi
echo "No supported application launcher is installed" >&2]],
}
