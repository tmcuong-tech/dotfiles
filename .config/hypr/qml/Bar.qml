pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland

PanelWindow {
    id: bar

    anchors {
        top: true
        left: true
        right: true
    }
    margins {
        top: 6
        left: 10
        right: 10
    }
    implicitHeight: Theme.barHeight
    color: "transparent"
    WlrLayershell.layer: WlrLayer.Top
    WlrLayershell.namespace: "quickshell-bar"

    property string clockLabel: clockString()
    readonly property string shellConfigPath: Quickshell.shellPath("shell.qml").replace(/\/shell\.qml$/, "")

    function pad2(n) {
        return n < 10 ? "0" + n : "" + n
    }

    // "Thu 11 12 2026 16:30" - English day name, then dd mm yyyy HH:MM.
    function clockString() {
        const d = new Date()
        const day = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"][d.getDay()]
        return day + " " + pad2(d.getDate()) + " " + pad2(d.getMonth() + 1) + " "
            + d.getFullYear() + " " + pad2(d.getHours()) + ":" + pad2(d.getMinutes())
    }

    SystemStats {
        id: stats
    }

    // ----- Layout -----
    RowLayout {
        anchors.fill: parent
        spacing: 8

        // Left: launcher + workspaces
        Row {
            spacing: 6
            Layout.alignment: Qt.AlignVCenter

            Pill {
                onClicked: Quickshell.execDetached([
                    "quickshell", "ipc", "--any-display",
                    "-p", bar.shellConfigPath, "call", "launcher", "toggle"
                ])
                content: [
                    Text {
                        text: "\uF17C" // Linux (Tux)
                        color: Theme.blue
                        font.family: Theme.fontFamily
                        font.pixelSize: Theme.iconSize
                        font.bold: true
                    }
                ]
            }

            Rectangle {
                visible: stats.workspaces.length > 0
                implicitHeight: 30
                implicitWidth: wsRow.implicitWidth + 14
                radius: 15
                color: Qt.rgba(Theme.bg.r, Theme.bg.g, Theme.bg.b, 0.85)

                Row {
                    id: wsRow
                    anchors.centerIn: parent
                    spacing: 4

                    Repeater {
                        model: stats.workspaces
                        delegate: Rectangle {
                            id: wsDelegate
                            required property var modelData
                            readonly property bool focused: modelData.is_focused === true
                            readonly property bool active: modelData.is_active === true

                            width: 24
                            height: 22
                            radius: 11
                            color: focused ? Theme.teal : (active ? Theme.surface : (wsMouse.containsMouse ? Theme.surfaceAlt : "transparent"))

                            Behavior on color { ColorAnimation { duration: 120 } }

                            Text {
                                anchors.centerIn: parent
                                text: wsDelegate.modelData.name ? wsDelegate.modelData.name : String(wsDelegate.modelData.idx)
                                color: wsDelegate.focused ? Theme.bgSolid : (wsDelegate.active ? Theme.text : Theme.subtext)
                                font.family: Theme.fontFamily
                                font.pixelSize: 12
                                font.bold: wsDelegate.focused || wsDelegate.active
                            }

                            MouseArea {
                                id: wsMouse
                                anchors.fill: parent
                                hoverEnabled: true
                                onClicked: stats.focusWorkspace(wsDelegate.modelData.idx)
                            }
                        }
                    }
                }
            }
        }

        Item { Layout.fillWidth: true }

        // Right: system indicators
        Row {
            spacing: 6
            Layout.alignment: Qt.AlignVCenter

            Pill {
                id: cpuPill
                onClicked: stats.openSystemMonitor()
                content: [
                    Text {
                        text: "\uF2DB  " + Math.round(stats.cpuUsage) + "%"
                        color: Theme.sky
                        font.family: Theme.fontFamily
                        font.pixelSize: Theme.fontSize
                        font.bold: true
                    }
                ]

                Tooltip {
                    anchorItem: cpuPill
                    visible: cpuPill.hovered
                    title: "CPU"
                    value: stats.cpuUsage.toFixed(1) + "%"
                    detail: "Current processor load"
                    accent: Theme.sky
                    progress: stats.cpuUsage / 100
                }
            }

            Pill {
                id: memPill
                onClicked: stats.openSystemMonitor()
                content: [
                    Text {
                        text: "\uEFC5  " + stats.memUsage + "%"
                        color: Theme.mauve
                        font.family: Theme.fontFamily
                        font.pixelSize: Theme.fontSize
                        font.bold: true
                    }
                ]

                Tooltip {
                    anchorItem: memPill
                    visible: memPill.hovered
                    title: "Memory"
                    value: stats.gib(stats.memUsedBytes) + " GB"
                    detail: "of " + stats.gib(stats.memTotalBytes) + " GB  ·  " + stats.memUsage + "% used"
                    accent: Theme.mauve
                    progress: stats.memUsage / 100
                }
            }

            Pill {
                id: briPill
                visible: stats.hasBacklight
                onClicked: stats.adjustBrightness(5)
                onRightClicked: stats.adjustBrightness(-5)
                onWheel: (deltaY) => stats.adjustBrightness(deltaY > 0 ? 5 : -5)
                content: [
                    Text {
                        text: Theme.iconForBrightness(stats.brightnessPct) + "  " + stats.brightnessPct + "%"
                        color: Theme.peach
                        font.family: Theme.fontFamily
                        font.pixelSize: Theme.fontSize
                        font.bold: true
                    }
                ]

                Tooltip {
                    anchorItem: briPill
                    visible: briPill.hovered && stats.hasBacklight
                    title: "Brightness"
                    value: stats.brightnessPct + "%"
                    detail: "Display backlight"
                    accent: Theme.peach
                    progress: stats.brightnessPct / 100
                }
            }

            Pill {
                id: volPill
                visible: stats.hasAudio
                onClicked: stats.openAudioMixer()
                onRightClicked: stats.toggleMute()
                onWheel: (deltaY) => stats.adjustVolume(deltaY > 0 ? 5 : -5)
                content: [
                    Item {
                        width: 18
                        height: 18

                        Text {
                            anchors.centerIn: parent
                            text: Theme.iconForVolume(stats.volumePct, stats.muted, stats.usingHeadphones)
                            color: (stats.muted || stats.volumePct <= 0) ? Theme.overlay : Theme.green
                            font.family: Theme.fontFamily
                            font.pixelSize: Theme.iconSize
                            font.bold: true
                        }

                        Rectangle {
                            visible: stats.muted || stats.volumePct <= 0
                            width: 17
                            height: 2
                            radius: 1
                            anchors.centerIn: parent
                            rotation: 45
                            color: Theme.overlay
                        }
                    },
                    Text {
                        text: stats.muted ? "muted" : (stats.volumePct + "%")
                        color: (stats.muted || stats.volumePct <= 0) ? Theme.overlay : Theme.green
                        font.family: Theme.fontFamily
                        font.pixelSize: Theme.fontSize
                        font.bold: true
                    }
                ]

                Tooltip {
                    anchorItem: volPill
                    visible: volPill.hovered && stats.hasAudio
                    title: "Volume"
                    value: stats.muted ? "Muted" : stats.volumePct + "%"
                    detail: stats.muted ? "Audio output is muted" : (stats.usingHeadphones ? "Headphones output" : "Audio output")
                    accent: Theme.green
                    progress: stats.volumePct / 100
                }
            }

            Pill {
                id: netPill
                onClicked: stats.openNetworkSettings()
                content: [
                    Item {
                        width: 18
                        height: 18

                        Text {
                            anchors.centerIn: parent
                            text: stats.netConnected && stats.netKind === "ethernet" ? "\uF796" : "\uF1EB"
                            color: stats.netConnected ? Theme.blue : Theme.overlay
                            font.family: Theme.fontFamily
                            font.pixelSize: Theme.iconSize
                            font.bold: true
                        }

                        Rectangle {
                            visible: !stats.netConnected
                            width: 17
                            height: 2
                            radius: 1
                            anchors.centerIn: parent
                            rotation: 45
                            color: Theme.overlay
                        }
                    },
                    Row {
                        spacing: 3

                        Text {
                            text: "\uF062"
                            color: Theme.green
                            font.family: Theme.fontFamily
                            font.pixelSize: 11
                            font.bold: true
                        }

                        Text {
                            text: stats.formatNetworkRate(stats.netUploadBps)
                            color: Theme.text
                            font.family: Theme.fontFamily
                            font.pixelSize: 11
                        }
                    },

                    Text {
                        text: "/"
                        color: Theme.overlay
                        font.family: Theme.fontFamily
                        font.pixelSize: 11
                    },

                    Row {
                        spacing: 3

                        Text {
                            text: "\uF063"
                            color: Theme.sky
                            font.family: Theme.fontFamily
                            font.pixelSize: 11
                            font.bold: true
                        }

                        Text {
                            text: stats.formatNetworkRate(stats.netDownloadBps)
                            color: Theme.text
                            font.family: Theme.fontFamily
                            font.pixelSize: 11
                        }
                    }
                ]

                Tooltip {
                    anchorItem: netPill
                    visible: netPill.hovered
                    title: "Network"
                    value: stats.netConnected ? (stats.netKind === "ethernet" ? "Ethernet" : "Wi-Fi") : "Disconnected"
                    detail: stats.netConnected
                        ? (stats.netIp !== "" ? stats.netIp + " · " : "")
                            + stats.formatNetworkRate(stats.netUploadBps) + " upload / " + stats.formatNetworkRate(stats.netDownloadBps) + " download"
                        : "No active connection"
                    accent: stats.netConnected ? Theme.blue : Theme.red
                }
            }

            Pill {
                id: btPill
                visible: stats.hasBt
                onClicked: stats.openBluetoothManager()
                content: [
                    Item {
                        width: 18
                        height: 18

                        Text {
                            anchors.centerIn: parent
                            text: "\uF294"
                            color: stats.btPowered ? Theme.sapphire : Theme.overlay
                            font.family: Theme.fontFamily
                            font.pixelSize: Theme.iconSize
                            font.bold: true
                        }

                        Rectangle {
                            visible: !stats.btPowered
                            width: 17
                            height: 2
                            radius: 1
                            anchors.centerIn: parent
                            rotation: 45
                            color: Theme.overlay
                        }
                    }
                ]

                Tooltip {
                    anchorItem: btPill
                    visible: btPill.hovered && stats.hasBt
                    title: "Bluetooth"
                    value: stats.btPowered ? "On" : "Off"
                    detail: stats.btPowered ? "Adapter is powered" : "Adapter is off"
                    accent: Theme.sapphire
                }
            }

            Pill {
                id: batPill
                visible: stats.hasBattery
                content: [
                    Row {
                        spacing: 4

                        Item {
                            width: 20
                            height: 20

                            Text {
                                anchors.centerIn: parent
                                text: Theme.iconForBattery(stats.batteryPct)
                                color: Theme.yellow
                                font.family: Theme.fontFamily
                                font.pixelSize: Theme.iconSize
                                font.bold: true
                            }

                            Rectangle {
                                visible: stats.batteryCharging || stats.batteryOnExternalPower
                                z: 1
                                width: 10
                                height: 10
                                radius: 5
                                anchors.right: parent.right
                                anchors.top: parent.top
                                color: Theme.bgSolid

                                Text {
                                    anchors.centerIn: parent
                                    text: "\uF0E7"
                                    color: Theme.green
                                    font.family: Theme.fontFamily
                                    font.pixelSize: 8
                                    font.bold: true
                                }
                            }
                        }

                        Text {
                            text: stats.batteryPct + "%"
                            color: Theme.yellow
                            font.family: Theme.fontFamily
                            font.pixelSize: Theme.fontSize
                            font.bold: true
                        }
                    }
                ]

                Tooltip {
                    anchorItem: batPill
                    visible: batPill.hovered && stats.hasBattery
                    title: "Battery"
                    value: stats.batteryPct + "%"
                    detail: stats.batteryCharging
                        ? "Charging"
                        : (stats.batteryOnExternalPower ? "Connected to power" : "Discharging")
                    accent: Theme.yellow
                    progress: stats.batteryPct / 100
                }
            }

            Pill {
                onClicked: Quickshell.execDetached([
                    "quickshell", "ipc", "--any-display",
                    "-p", bar.shellConfigPath, "call", "power", "toggle"
                ])
                content: [
                    Text {
                        text: "\uF011"
                        color: Theme.red
                        font.family: Theme.fontFamily
                        font.pixelSize: Theme.iconSize
                        font.bold: true
                    }
                ]
            }
        }
    }

    Pill {
        id: clockPill
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.verticalCenter: parent.verticalCenter
        content: [
            Text {
                text: "\uF017  " + bar.clockLabel
                color: Theme.text
                font.family: Theme.fontFamily
                font.pixelSize: Theme.fontSize
                font.bold: true
            }
        ]

        Tooltip {
            anchorItem: clockPill
            visible: clockPill.hovered
            mode: "calendar"
        }
    }

    Timer {
        interval: 1000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: bar.clockLabel = bar.clockString()
    }
}
