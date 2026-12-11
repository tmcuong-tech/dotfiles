pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import Quickshell.Wayland

PanelWindow {
    id: root
    property bool isOpen: false
    visible: isOpen

    anchors { top: true; bottom: true; left: true; right: true }
    color: Qt.rgba(Theme.bgSolid.r, Theme.bgSolid.g, Theme.bgSolid.b, 0.35)
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive
    WlrLayershell.namespace: "quickshell-power"

    function close() { isOpen = false }
    function run(cmd) { close(); Quickshell.execDetached(cmd) }

    MouseArea { anchors.fill: parent; onClicked: root.close() }

    Rectangle {
        width: 260
        height: content.implicitHeight + 24
        anchors.top: parent.top
        anchors.right: parent.right
        anchors.topMargin: 44
        anchors.rightMargin: 12
        radius: Theme.radius + 4
        color: Qt.rgba(Theme.bg.r, Theme.bg.g, Theme.bg.b, 0.96)
        border.color: Theme.surfaceAlt
        border.width: 1

        MouseArea { anchors.fill: parent }

        Column {
            id: content
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.margins: 12
            spacing: 6

            Text {
                text: "Power"
                color: Theme.subtext
                font.family: Theme.fontFamily
                font.pixelSize: 12
                font.bold: true
                leftPadding: 8
                bottomPadding: 4
            }

            Repeater {
                model: [
                    { icon: "\uF023", label: "Lock",     color: Theme.blue,   cmd: ["qs", "ipc", "call", "lock", "activate"] },
                    { icon: "\uF186", label: "Suspend",  color: Theme.mauve,  cmd: ["systemctl", "suspend"] },
                    { icon: "\uF2F1", label: "Reboot",   color: Theme.peach,  cmd: ["systemctl", "reboot"] },
                    { icon: "\uF011", label: "Shutdown", color: Theme.red,    cmd: ["systemctl", "poweroff"] },
                    { icon: "\uF08B", label: "Logout",   color: Theme.yellow, cmd: ["sh", "-c", "if [ -n \"$NIRI_SOCKET\" ]; then niri msg action quit; elif [ -n \"$HYPRLAND_INSTANCE_SIGNATURE\" ]; then hyprctl dispatch exit; elif [ -n \"$SWAYSOCK\" ]; then swaymsg exit; else loginctl terminate-user \"$USER\"; fi"] }
                ]

                delegate: Rectangle {
                    id: menuDelegate
                    required property var modelData
                    width: content.width
                    height: 38
                    radius: Theme.radius
                    color: hover.containsMouse ? Theme.surface : "transparent"

                    Row {
                        anchors.fill: parent
                        anchors.leftMargin: 12
                        spacing: 12
                        Text {
                            anchors.verticalCenter: parent.verticalCenter
                            text: menuDelegate.modelData.icon
                            color: menuDelegate.modelData.color
                            font.family: Theme.fontFamily
                            font.pixelSize: Theme.iconSize
                            width: 18
                            horizontalAlignment: Text.AlignHCenter
                        }
                        Text {
                            anchors.verticalCenter: parent.verticalCenter
                            text: menuDelegate.modelData.label
                            color: menuDelegate.modelData.color
                            font.family: Theme.fontFamily
                            font.pixelSize: Theme.fontSize
                            font.bold: true
                        }
                    }

                    MouseArea {
                        id: hover
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: root.run(menuDelegate.modelData.cmd)
                    }
                }
            }
        }
    }

    Item {
        id: escapeItem
        focus: root.isOpen
        Keys.onEscapePressed: root.close()
    }

    onIsOpenChanged: {
        if (isOpen) focusTimer.restart()
    }

    Timer {
        id: focusTimer
        interval: 50
        repeat: false
        onTriggered: escapeItem.forceActiveFocus()
    }
}
