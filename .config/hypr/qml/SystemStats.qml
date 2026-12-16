pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Hyprland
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
    property real netUploadBps: 0
    property real netDownloadBps: 0
    property string prevNetIface: ""
    property real prevNetTxBytes: 0
    property real prevNetRxBytes: 0
    property real prevNetSampleTime: 0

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

    function formatNetworkRate(bytesPerSecond) {
        const bitsPerSecond = Math.max(0, bytesPerSecond * 8)
        return bitsPerSecond >= 1000000
            ? (bitsPerSecond / 1000000).toFixed(1) + " Mbps"
            : Math.round(bitsPerSecond / 1000) + " Kbps"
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
        const iface = net && net.iface ? String(net.iface).trim() : ""
        const rxBytes = Number(net && net.rx) || 0
        const txBytes = Number(net && net.tx) || 0
        const now = Date.now()
        netKind = kind
        netConnected = kind === "wifi" || kind === "ethernet"
        netIp = net && net.ip ? String(net.ip).trim() : ""

        if (netConnected && iface && iface === prevNetIface && now > prevNetSampleTime
                && rxBytes >= prevNetRxBytes && txBytes >= prevNetTxBytes) {
            const elapsed = (now - prevNetSampleTime) / 1000
            netDownloadBps = (rxBytes - prevNetRxBytes) / elapsed
            netUploadBps = (txBytes - prevNetTxBytes) / elapsed
        } else {
            netDownloadBps = 0
            netUploadBps = 0
        }

        prevNetIface = netConnected ? iface : ""
        prevNetRxBytes = rxBytes
        prevNetTxBytes = txBytes
        prevNetSampleTime = now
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

    function runInTerminal(args) {
        Theme.openTerminal(args)
    }

    function focusWorkspace(idx) {
        const target = String(idx)
        const hyprlandSignature = Quickshell.env("HYPRLAND_INSTANCE_SIGNATURE") || ""

        if (hyprlandSignature !== "") {
            // Lua-mode Hyprland expects a dispatcher expression, while
            // hyprlang mode expects the traditional "workspace N" syntax.
            const request = Hyprland.usingLua
                ? "hl.dsp.focus({ workspace = " + target + " })"
                : "workspace " + target
            Hyprland.dispatch(request)
            return
        }

        Quickshell.execDetached([stats.workspacesScript, "focus", target])
    }

    function openSystemMonitor() {
        runInTerminal([
            "sh", "-c",
            "for m do command -v \"$m\" >/dev/null 2>&1 && exec \"$m\"; done; printf '%s\\n' 'No system monitor is installed' >&2; exit 127",
            "sh", Theme.systemMonitor, "btop", "htop", "top"
        ])
    }

    function adjustBrightness(deltaPct) {
        if (brightnessPct >= 0) {
            brightnessPct = Math.max(20, clampPct(brightnessPct + deltaPct))
        }

        const delta = Math.abs(deltaPct)
        const isDecrease = deltaPct < 0
        const script =
            "command -v brightnessctl >/dev/null 2>&1 || exit 127; " +
            "current=$(brightnessctl -m 2>/dev/null | awk -F, 'NR==1 { for (i=1;i<=NF;i++) { pct=$i; gsub(/%/, \"\", pct); gsub(/[[:space:]]/, \"\", pct); if ($i ~ /%/ && pct ~ /^[0-9]+([.][0-9]+)?$/) { printf \"%.0f\", pct; exit } } }'); " +
            "[ -n \"$current\" ] || exit 0; " +
            (isDecrease
                ? "target=$((current - " + delta + ")); [ \"$target\" -lt 20 ] && target=20; brightnessctl set \"$target\%\""
                : "target=$((current + " + delta + ")); [ \"$target\" -gt 100 ] && target=100; brightnessctl set \"$target\%\"")

        Quickshell.execDetached(["sh", "-c", script])
        briRefreshTimer.restart()
        briRetryTimer.restart()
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
            "if command -v nmtui >/dev/null 2>&1; then exec sh -c \"$1\" open-terminal \"$2\" nmtui; fi; " +
            "printf '%s\\n' 'No network settings app or nmtui is installed' >&2; exit 127"
        Quickshell.execDetached([
            "sh", "-c", script, "sh", Theme.terminalLauncherScript, Theme.terminal
        ])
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
        id: briRetryTimer
        interval: 350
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
