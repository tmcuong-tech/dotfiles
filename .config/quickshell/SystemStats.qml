pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.Pipewire
import Quickshell.Services.UPower

Scope {
    id: stats

    readonly property string statsScript: Quickshell.shellPath("bin/sys-stats")
    readonly property string workspacesScript: Quickshell.shellPath("bin/workspaces")
    readonly property bool hasCompositorSocket:
        (Quickshell.env("NIRI_SOCKET") || "") !== ""
        || (Quickshell.env("HYPRLAND_INSTANCE_SIGNATURE") || "") !== ""
        || (Quickshell.env("SWAYSOCK") || "") !== ""

    // ----- Workspaces -----
    property var workspaces: []

    // ----- CPU / Memory -----
    property real cpuUsage: 0
    property int memUsage: 0
    property real memUsedBytes: 0
    property real memTotalBytes: 0
    property real prevCpuIdle: 0
    property real prevCpuTotal: 0

    // ----- Backlight -----
    property int brightnessPct: -1
    property bool hasBacklight: false

    // ----- Network -----
    property bool netConnected: false
    property string netKind: ""
    property string netIp: ""

    // ----- Bluetooth -----
    property bool btPowered: false
    property bool hasBt: false

    // ----- Audio (PipeWire) -----
    PwObjectTracker { objects: [Pipewire.defaultAudioSink] }
    readonly property var audioSink: Pipewire.defaultAudioSink
    readonly property bool hasAudio: audioSink && audioSink.audio
    readonly property int volumePct: hasAudio ? Math.round(audioSink.audio.volume * 100) : 0
    readonly property bool muted: hasAudio ? audioSink.audio.muted : false
    readonly property bool usingHeadphones: hasAudio ? isHeadphoneSink(audioSink) : false

    // ----- Battery (UPower) -----
    readonly property bool hasBattery: UPower.displayDevice && UPower.displayDevice.isLaptopBattery
    readonly property int batteryPct: hasBattery ? Math.round(UPower.displayDevice.percentage * 100) : 0
    readonly property bool batteryCharging: hasBattery && UPower.displayDevice.state === UPowerDeviceState.Charging
    readonly property bool batteryOnExternalPower: hasBattery && !UPower.onBattery

    // ----- Helpers -----
    function metadataText(value, depth) {
        if (value === null || value === undefined) return ""
        if (typeof value === "string" || typeof value === "number") return String(value) + " "
        if (typeof value !== "object" || depth >= 3) return ""

        let text = ""
        if (Array.isArray(value)) {
            for (let i = 0; i < value.length; ++i)
                text += metadataText(value[i], depth + 1)
            return text
        }

        for (const key of Object.keys(value))
            text += key + " " + metadataText(value[key], depth + 1)
        return text
    }

    function isHeadphoneSink(sink) {
        if (!sink) return false

        const text = (
            metadataText(sink.description, 0) +
            metadataText(sink.name, 0) +
            metadataText(sink.nick, 0) +
            metadataText(sink.properties, 0)
        ).toLowerCase()

        return /headphone|headset|head.?phone|tai ?nghe|hands[- ]?free|audio-headphones|audio-headset/.test(text)
    }

    function clampPct(v) {
        return Math.max(0, Math.min(100, v))
    }

    function gib(bytes) {
        return (bytes / 1073741824).toFixed(2)
    }

    function updateCpu(cpu) {
        if (!cpu || typeof cpu.idle !== "number" || typeof cpu.total !== "number") return

        if (prevCpuTotal > 0 && cpu.total > prevCpuTotal) {
            const usage = 100 * (1 - (cpu.idle - prevCpuIdle) / (cpu.total - prevCpuTotal))
            cpuUsage = clampPct(usage)
        }
        prevCpuIdle = cpu.idle
        prevCpuTotal = cpu.total
    }

    function updateMem(mem) {
        if (!mem) return
        memUsage = clampPct(parseInt(mem.pct, 10) || 0)
        memUsedBytes = Number(mem.used) || 0
        memTotalBytes = Number(mem.total) || 0
    }

    function updateBrightness(bri) {
        if (bri === null || bri === undefined) {
            hasBacklight = false
            brightnessPct = -1
        } else {
            hasBacklight = true
            brightnessPct = clampPct(parseInt(bri, 10) || 0)
        }
    }

    function updateNetwork(net) {
        const kind = net && net.kind ? String(net.kind).trim() : ""
        netKind = kind
        netConnected = kind === "wifi" || kind === "ethernet"
        netIp = net && net.ip ? String(net.ip).trim() : ""
    }

    function updateBluetooth(bt) {
        const state = bt ? String(bt).trim() : "missing"
        hasBt = state !== "missing"
        btPowered = state === "on"
    }

    function applyStats(data) {
        if (!data || typeof data !== "object") return
        updateCpu(data.cpu)
        updateMem(data.mem)
        updateBrightness(data.brightness)
        updateNetwork(data.net)
        updateBluetooth(data.bluetooth)
    }

    // ----- Actions -----
    function refreshSystem() {
        if (!sysProc.running) {
            sysProc.running = true
        }
    }

    function runInTerminal(cmd) {
        const script =
            "for t in \"$TERMINAL\" " + Theme.terminal + " kitty foot alacritty wezterm ghostty konsole gnome-terminal xterm; do " +
            "  [ -n \"$t\" ] && command -v \"$t\" >/dev/null 2>&1 && exec \"$t\" -e " + cmd + "; " +
            "done"
        Quickshell.execDetached(["sh", "-c", script])
    }

    function focusWorkspace(idx) {
        Quickshell.execDetached([stats.workspacesScript, "focus", String(idx)])
    }

    function openSystemMonitor() {
        runInTerminal("sh -c 'for m in " + Theme.systemMonitor + " btop htop top; do command -v \"$m\" >/dev/null 2>&1 && exec \"$m\"; done'")
    }

    function adjustBrightness(deltaPct) {
        const step = deltaPct >= 0
            ? ("+" + Math.abs(deltaPct) + "%")
            : (Math.abs(deltaPct) + "%-")
        Quickshell.execDetached(["sh", "-c", "command -v brightnessctl >/dev/null 2>&1 && brightnessctl set " + step])
        briRefreshTimer.restart()
    }

    function openAudioMixer() {
        Quickshell.execDetached(["sh", "-c", "for app in pavucontrol pwvucontrol helvum; do command -v \"$app\" >/dev/null 2>&1 && exec \"$app\"; done"])
    }

    function toggleMute() {
        Quickshell.execDetached(["wpctl", "set-mute", "@DEFAULT_AUDIO_SINK@", "toggle"])
    }

    function adjustVolume(deltaPct) {
        const step = deltaPct >= 0
            ? (Math.abs(deltaPct) + "%+")
            : (Math.abs(deltaPct) + "%-")
        Quickshell.execDetached(["wpctl", "set-volume", "-l", "1.0", "@DEFAULT_AUDIO_SINK@", step])
    }

    function openNetworkSettings() {
        const script =
            "if command -v networkmanager_dmenu >/dev/null 2>&1; then exec networkmanager_dmenu; fi; " +
            "if command -v nm-connection-editor >/dev/null 2>&1; then exec nm-connection-editor; fi; " +
            "for t in \"$TERMINAL\" " + Theme.terminal + " kitty foot alacritty wezterm ghostty konsole gnome-terminal xterm; do " +
            "  [ -n \"$t\" ] && command -v \"$t\" >/dev/null 2>&1 && exec \"$t\" -e nmtui; " +
            "done"
        Quickshell.execDetached(["sh", "-c", script])
    }

    function openBluetoothManager() {
        Quickshell.execDetached(["sh", "-c", "for app in blueman-manager overskride; do command -v \"$app\" >/dev/null 2>&1 && exec \"$app\"; done"])
    }

    // ----- Data sources -----
    Process {
        id: wsProc
        command: [stats.workspacesScript, "list"]
        stdout: StdioCollector {
            onStreamFinished: {
                try {
                    const list = JSON.parse(text)
                    list.sort((a, b) => a.idx - b.idx)
                    stats.workspaces = list
                } catch (e) {
                    // ignore malformed output
                }
            }
        }
    }

    Process {
        id: sysProc
        command: [stats.statsScript]
        stdout: StdioCollector {
            onStreamFinished: {
                try {
                    stats.applyStats(JSON.parse(text))
                } catch (e) {
                    // ignore malformed output
                }
            }
        }
    }

    Timer {
        id: briRefreshTimer
        interval: 80
        repeat: false
        onTriggered: stats.refreshSystem()
    }

    Timer {
        interval: 400
        running: stats.hasCompositorSocket
        repeat: true
        triggeredOnStart: true
        onTriggered: {
            if (!wsProc.running) wsProc.running = true
        }
    }

    Timer {
        interval: 2000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: stats.refreshSystem()
    }
}
