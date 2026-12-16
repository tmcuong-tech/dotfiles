pragma Singleton
import QtQuick
import Quickshell

QtObject {
    // Colors (Catppuccin Mocha-inspired)
    readonly property color bg: "#1e1e2e"
    readonly property color bgAlt: "#181825"
    readonly property color bgSolid: "#11111b"
    readonly property color surface: "#313244"
    readonly property color surfaceAlt: "#45475a"
    readonly property color overlay: "#6c7086"

    readonly property color text: "#cdd6f4"
    readonly property color subtext: "#a6adc8"

    readonly property color blue: "#89b4fa"
    readonly property color teal: "#94e2d5"
    readonly property color green: "#a6e3a1"
    readonly property color yellow: "#f9e2af"
    readonly property color peach: "#fab387"
    readonly property color mauve: "#cba6f7"
    readonly property color red: "#f38ba8"
    readonly property color sky: "#89dceb"
    readonly property color sapphire: "#74c7ec"

    // Typography
    readonly property string fontFamily: "JetBrainsMono Nerd Font"
    readonly property int fontSize: 13
    readonly property int iconSize: 14

    // Layout
    readonly property int radius: 12
    readonly property int panelMargin: 8
    readonly property int barHeight: 34

    // Common paths / commands
    readonly property string home: Quickshell.env("HOME")
    readonly property string terminal: "kitty"
    readonly property string systemMonitor: "btop"
    readonly property string terminalLauncherScript: `preferred=$1
shift
launch() {
    terminal=$1
    shift
    [ -n "$terminal" ] || return 1
    command -v "$terminal" >/dev/null 2>&1 || return 1
    case \${terminal##*/} in
        kitty) exec "$terminal" "$@" ;;
        wezterm) exec "$terminal" start -- "$@" ;;
        gnome-terminal) exec "$terminal" -- "$@" ;;
        *) exec "$terminal" -e "$@" ;;
    esac
}
if [ -n "\${TERMINAL:-}" ] && [ "$TERMINAL" != "$preferred" ]; then
    launch "$TERMINAL" "$@" && exit 0
fi
launch "$preferred" "$@" && exit 0
for terminal in kitty foot alacritty wezterm ghostty konsole gnome-terminal xterm; do
    [ "$terminal" = "$preferred" ] && continue
    [ "$terminal" = "\${TERMINAL:-}" ] && continue
    launch "$terminal" "$@" && exit 0
done
echo "open-terminal: no supported terminal emulator is installed" >&2
exit 127`

    function openTerminal(args) {
        const command = ["sh", "-c", terminalLauncherScript, "open-terminal", terminal]
        for (const arg of args)
            command.push(arg)
        Quickshell.execDetached(command)
    }

    function sessionAction(action) {
        const script = `action=$1
case $action in
    suspend|reboot|poweroff)
        if command -v loginctl >/dev/null 2>&1 && loginctl "$action"; then exit 0; fi
        if command -v systemctl >/dev/null 2>&1; then exec systemctl "$action"; fi
        echo "session-action: no systemctl or loginctl is available" >&2
        exit 127
        ;;
    logout)
        if [ -n "\${NIRI_SOCKET:-}" ] && command -v niri >/dev/null 2>&1; then exec niri msg action quit; fi
        if [ -n "\${HYPRLAND_INSTANCE_SIGNATURE:-}" ]; then
            if command -v hyprctl >/dev/null 2>&1; then exec hyprctl dispatch 'hl.dsp.exit()'; fi
        fi
        if [ -n "\${SWAYSOCK:-}" ] && command -v swaymsg >/dev/null 2>&1; then exec swaymsg exit; fi
        if [ -n "\${XDG_SESSION_ID:-}" ] && command -v loginctl >/dev/null 2>&1; then exec loginctl terminate-session "$XDG_SESSION_ID"; fi
        echo "session-action: cannot identify a supported current session to log out" >&2
        exit 127
        ;;
esac`
        Quickshell.execDetached(["sh", "-c", script, "session-action", action])
    }

    function iconForVolume(pct, muted, usingHeadphones) {
        if (usingHeadphones) return "\uF025"
        if (muted) return "\uF026"
        if (pct <= 0) return "\uF026"
        if (pct < 35) return "\uF027"
        return "\uF028"
    }

    function iconForBattery(pct) {
        if (pct >= 90) return "\uF240"
        if (pct >= 70) return "\uF241"
        if (pct >= 50) return "\uF242"
        if (pct >= 25) return "\uF243"
        return "\uF244"
    }

    function iconForBrightness(pct) {
        if (pct < 34) return "\uF186"
        if (pct < 67) return "\uF042"
        return "\uF185"
    }
}
