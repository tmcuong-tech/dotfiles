pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Services.Notifications

PanelWindow {
    id: root

    anchors { top: true; right: true }
    margins { top: 44; right: 10 }
    implicitWidth: 360
    implicitHeight: Math.max(1, list.implicitHeight)
    color: "transparent"
    visible: notifServer.trackedNotifications.values.length > 0

    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.namespace: "quickshell-notifications"
    exclusionMode: ExclusionMode.Ignore

    NotificationServer {
        id: notifServer
        onNotification: (notif) => {
            notif.tracked = true
        }
    }

    Column {
        id: list
        width: parent.width
        spacing: 8

        Repeater {
            model: notifServer.trackedNotifications

            delegate: Rectangle {
                id: notifDelegate
                required property var modelData
                width: list.width
                radius: Theme.radius
                color: Qt.rgba(Theme.bg.r, Theme.bg.g, Theme.bg.b, 0.96)
                border.color: Theme.blue
                border.width: 1
                implicitHeight: content.implicitHeight + 20

                Column {
                    id: content
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.top: parent.top
                    anchors.margins: 12
                    spacing: 6

                    Row {
                        width: parent.width
                        spacing: 8

                        Text {
                            text: "\uF0F3"
                            color: Theme.blue
                            font.family: Theme.fontFamily
                            font.pixelSize: Theme.iconSize
                        }

                        Text {
                            width: parent.width - 24
                            text: notifDelegate.modelData.summary || "(no title)"
                            color: Theme.blue
                            font.family: Theme.fontFamily
                            font.pixelSize: Theme.fontSize
                            font.bold: true
                            elide: Text.ElideRight
                        }
                    }

                    Text {
                        width: parent.width
                        visible: (notifDelegate.modelData.body || "").length > 0
                        text: notifDelegate.modelData.body
                        color: Theme.text
                        font.family: Theme.fontFamily
                        font.pixelSize: 12
                        wrapMode: Text.WordWrap
                        maximumLineCount: 6
                        elide: Text.ElideRight
                        textFormat: Text.PlainText
                    }

                    Text {
                        visible: (notifDelegate.modelData.appName || "").length > 0
                        text: notifDelegate.modelData.appName
                        color: Theme.overlay
                        font.family: Theme.fontFamily
                        font.pixelSize: 10
                        elide: Text.ElideRight
                    }
                }

                MouseArea {
                    id: notifMouse
                    anchors.fill: parent
                    hoverEnabled: true
                    acceptedButtons: Qt.LeftButton | Qt.RightButton
                    onClicked: notifDelegate.modelData.dismiss()
                }

                Timer {
                    interval: notifDelegate.modelData.expireTimeout > 0
                        ? notifDelegate.modelData.expireTimeout
                        : 6000
                    running: !notifMouse.containsMouse && notifDelegate.modelData.expireTimeout !== 0
                    repeat: false
                    onTriggered: notifDelegate.modelData.dismiss()
                }
            }
        }
    }
}
