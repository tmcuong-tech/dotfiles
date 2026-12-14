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
