pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Wayland

PanelWindow {
    id: root
    property bool isOpen: false
    visible: isOpen

    anchors { top: true; bottom: true; left: true; right: true }
    color: Qt.rgba(Theme.bgSolid.r, Theme.bgSolid.g, Theme.bgSolid.b, 0.45)
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive
    WlrLayershell.namespace: "quickshell-launcher"

    function close() {
        isOpen = false
    }

    function launchCurrent() {
        const idx = appList.currentIndex
        if (idx < 0 || idx >= appList.count) return
        const entry = appList.model[idx]
        if (!entry) return
        entry.execute()
        searchBox.text = ""
        close()
    }

    MouseArea {
        anchors.fill: parent
        onClicked: root.close()
    }

    Rectangle {
        id: panel
        width: Math.min(520, parent.width - 40)
        height: Math.min(480, parent.height - 80)
        anchors.centerIn: parent
        radius: Theme.radius + 4
        color: Qt.rgba(Theme.bg.r, Theme.bg.g, Theme.bg.b, 0.96)
        border.color: Theme.surfaceAlt
        border.width: 1

        scale: root.isOpen ? 1.0 : 0.96
        opacity: root.isOpen ? 1.0 : 0.0
        Behavior on scale { NumberAnimation { duration: 120; easing.type: Easing.OutQuad } }
        Behavior on opacity { NumberAnimation { duration: 120 } }

        MouseArea { anchors.fill: parent } // block backdrop click

        Column {
            anchors.fill: parent
            anchors.margins: 16
            spacing: 12

            TextField {
                id: searchBox
                width: parent.width
                height: 42
                placeholderText: "Search applications..."
                placeholderTextColor: Theme.overlay
                color: Theme.text
                font.family: Theme.fontFamily
                font.pixelSize: 14
                leftPadding: 14
                rightPadding: 14
                background: Rectangle {
                    color: Theme.surface
                    radius: Theme.radius
                    border.color: searchBox.activeFocus ? Theme.blue : Theme.surfaceAlt
                    border.width: 1
                }

                onTextChanged: appList.currentIndex = 0
                onAccepted: root.launchCurrent()

                Keys.onEscapePressed: root.close()
                Keys.onDownPressed: appList.incrementCurrentIndex()
                Keys.onUpPressed: appList.decrementCurrentIndex()
                Keys.onReturnPressed: root.launchCurrent()
                Keys.onEnterPressed: root.launchCurrent()
            }

            ListView {
                id: appList
                width: parent.width
                height: parent.height - searchBox.height - parent.spacing
                clip: true
                spacing: 4
                currentIndex: 0
                boundsBehavior: Flickable.StopAtBounds

                model: {
                    const q = searchBox.text.toLowerCase().trim()
                    const apps = DesktopEntries.applications.values.filter(app => !app.noDisplay && app.name)
                    const filtered = q === ""
                        ? apps
                        : apps.filter(app => {
                            const name = (app.name || "").toLowerCase()
                            const generic = (app.genericName || "").toLowerCase()
                            const comment = (app.comment || "").toLowerCase()
                            return name.includes(q) || generic.includes(q) || comment.includes(q)
                        })
                    filtered.sort((a, b) => (a.name || "").localeCompare(b.name || ""))
                    return filtered
                }

                delegate: Rectangle {
                    id: appDelegate
                    required property var modelData
                    required property int index
                    width: appList.width
                    height: 42
                    radius: Theme.radius
                    color: ListView.isCurrentItem ? Theme.surfaceAlt : (hover.containsMouse ? Theme.surface : "transparent")

                    Row {
                        anchors.fill: parent
                        anchors.leftMargin: 12
                        anchors.rightMargin: 12
                        spacing: 12

                        Item {
                            width: 22
                            height: 22
                            anchors.verticalCenter: parent.verticalCenter

                            Image {
                                id: icon
                                anchors.fill: parent
                                source: {
                                    const name = appDelegate.modelData.icon || ""
                                    if (!name) return ""
                                    // iconPath(name) resolves from theme; fall back to name as-is
                                    return Quickshell.iconPath(name, "application-x-executable")
                                }
                                sourceSize: Qt.size(22, 22)
                                fillMode: Image.PreserveAspectFit
                                asynchronous: true
                                visible: status === Image.Ready
                            }

                            Text {
                                anchors.centerIn: parent
                                visible: !icon.visible
                                text: "\uF135"
                                color: Theme.subtext
                                font.family: Theme.fontFamily
                                font.pixelSize: 14
                            }
                        }

                        Text {
                            anchors.verticalCenter: parent.verticalCenter
                            width: parent.width - 22 - 24
                            text: appDelegate.modelData.name || ""
                            color: ListView.isCurrentItem ? Theme.blue : Theme.text
                            font.family: Theme.fontFamily
                            font.pixelSize: Theme.fontSize
                            font.bold: ListView.isCurrentItem
                            elide: Text.ElideRight
                        }
                    }

                    MouseArea {
                        id: hover
                        anchors.fill: parent
                        hoverEnabled: true
                        onEntered: appList.currentIndex = appDelegate.index
                        onClicked: {
                            appList.currentIndex = appDelegate.index
                            root.launchCurrent()
                        }
                    }
                }

                Text {
                    anchors.centerIn: parent
                    visible: appList.count === 0
                    text: "No applications found"
                    color: Theme.overlay
                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.fontSize
                }
            }
        }
    }

    onIsOpenChanged: {
        if (isOpen) {
            searchBox.text = ""
            appList.currentIndex = 0
            focusTimer.restart()
        }
    }

    Timer {
        id: focusTimer
        interval: 50
        repeat: false
        onTriggered: searchBox.forceActiveFocus()
    }
}
