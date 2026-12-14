pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import Qt.labs.folderlistmodel
import Quickshell
import Quickshell.Wayland
import Quickshell.Io

PanelWindow {
    id: root
    property bool isOpen: false
    property string currentUrl: ""
    visible: isOpen

    anchors { top: true; bottom: true; left: true; right: true }
    color: Qt.rgba(Theme.bgSolid.r, Theme.bgSolid.g, Theme.bgSolid.b, 0.45)
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive
    WlrLayershell.namespace: "quickshell-wallpaper"

    readonly property string homeDir: Quickshell.env("HOME") || ""
    property string wallDir: homeDir + "/Pictures/Wallpapers"
    readonly property string setterScript: Quickshell.shellPath("bin/set-wallpaper")
    readonly property var extensions: ["jpg", "jpeg", "png", "webp"]
    readonly property var nameFilters: extensions.map(ext => "*." + toCaseInsensitiveGlob(ext))

    function close() { isOpen = false }

    // Keep currentUrl in sync with the grid selection.
    function syncCurrent() {
        if (grid.count <= 0) {
            root.currentUrl = ""
            return
        }
        const idx = Math.max(0, Math.min(grid.currentIndex, grid.count - 1))
        if (grid.currentIndex !== idx) grid.currentIndex = idx
        const u = folderModel.get(idx, "fileUrl")
        root.currentUrl = u ? u.toString() : ""
    }

    function toCaseInsensitiveGlob(query) {
        let out = ""
        for (let i = 0; i < query.length; i++) {
            const ch = query[i]
            const lo = ch.toLowerCase()
            const up = ch.toUpperCase()
            if (lo !== up) {
                out += "[" + lo + up + "]"
            } else if (ch === "*" || ch === "?" || ch === "[" || ch === "]") {
                out += "[" + ch + "]"
            } else {
                out += ch
            }
        }
        return out
    }

    function applyFilter() {
        const t = searchInput.text.trim()
        if (t.length === 0) {
            folderModel.nameFilters = root.nameFilters
        } else {
            const pattern = "*" + toCaseInsensitiveGlob(t) + "*."
            folderModel.nameFilters = root.extensions.map(ext => pattern + root.toCaseInsensitiveGlob(ext))
        }
        // Start from the first result whenever the search changes.
        grid.currentIndex = 0
        root.syncCurrent()
    }

    // Move the grid selection with the arrow keys. Left/right walk through the
    // list, up/down jump a full row, and the grid scrolls to keep the selected
    // item visible. Clamped at the first/last wallpaper.
    function moveSelection(dx, dy) {
        if (grid.count <= 0) return
        const cols = Math.max(1, Math.floor(grid.width / grid.cellWidth))
        let idx = grid.currentIndex < 0 ? 0 : grid.currentIndex

        if (dx !== 0) idx += dx
        if (dy !== 0) idx += dy * cols

        idx = Math.max(0, Math.min(grid.count - 1, idx))
        grid.currentIndex = idx
        grid.positionViewAtIndex(idx, GridView.Contain)
        root.syncCurrent()
    }

    function setWallpaper(path) {
        if (!path || path.length === 0) return
        root.isOpen = false

        // FolderListModel gives us a file:// URL; turn it back into a real
        // path (decoding %20 etc.) before handing it to the helper script.
        let p = String(path)
        if (p.startsWith("file://")) p = decodeURIComponent(p.substring(7))

        // The helper script starts the wallpaper daemon if needed, applies the
        // wallpaper, remembers it for the next login and refreshes the blurred
        // overview backdrop. Keeping it in one script means the picker and the
        // niri startup command always behave the same way.
        Quickshell.execDetached(["sh", root.setterScript, p])
    }

    FolderListModel {
        id: folderModel
        folder: "file://" + root.wallDir
        nameFilters: root.nameFilters
        showDirs: false
        showDotAndDotDot: false
        sortField: FolderListModel.Name
        onCountChanged: {
            if (root.isOpen) root.syncCurrent()
        }
    }

    // Pick the first usable wallpaper directory on this machine.
    Process {
        id: dirProc
        command: ["sh", "-c",
            "pics=\"${XDG_PICTURES_DIR:-}\"; " +
            "if [ -z \"$pics\" ] && [ -f \"${XDG_CONFIG_HOME:-$HOME/.config}/user-dirs.dirs\" ]; then " +
            "  . \"${XDG_CONFIG_HOME:-$HOME/.config}/user-dirs.dirs\" 2>/dev/null || true; " +
            "  pics=\"${XDG_PICTURES_DIR:-}\"; " +
            "fi; " +
            "for d in \"$pics/Wallpapers\" \"$HOME/Pictures/Wallpapers/Wallpapers\" \"$HOME/Pictures/Wallpapers\" \"$HOME/Wallpapers\" \"$pics\" \"$HOME/Pictures\" /usr/share/backgrounds; do " +
            "  [ -n \"$d\" ] && [ -d \"$d\" ] || continue; " +
            "  if find \"$d\" -maxdepth 1 -type f \\( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' \\) 2>/dev/null | head -n1 | grep -q .; then echo \"$d\"; exit 0; fi; " +
            "done; " +
            "echo \"${pics:-$HOME/Pictures}/Wallpapers\""
        ]
        stdout: SplitParser {
            onRead: (line) => {
                const dir = line.trim()
                if (dir.length > 0) {
                    root.wallDir = dir
                }
            }
        }
    }

    Component.onCompleted: dirProc.running = true

    MouseArea { anchors.fill: parent; onClicked: root.close() }

    Rectangle {
        id: panel
        width: Math.min(860, parent.width - 60)
        height: Math.min(620, parent.height - 80)
        anchors.centerIn: parent
        radius: Theme.radius + 4
        color: Qt.rgba(Theme.bg.r, Theme.bg.g, Theme.bg.b, 0.96)
        border.color: Theme.surfaceAlt
        border.width: 1

        scale: root.isOpen ? 1.0 : 0.96
        opacity: root.isOpen ? 1.0 : 0.0
        Behavior on scale { NumberAnimation { duration: 120; easing.type: Easing.OutQuad } }
        Behavior on opacity { NumberAnimation { duration: 120 } }

        MouseArea { anchors.fill: parent }

        Column {
            anchors.fill: parent
            anchors.margins: 16
            spacing: 12

            Row {
                width: parent.width
                spacing: 10

                TextField {
                    id: searchInput
                    width: parent.width - closeBtn.width - 10
                    height: 42
                    placeholderText: "Search wallpapers..."
                    placeholderTextColor: Theme.overlay
                    color: Theme.text
                    font.family: Theme.fontFamily
                    font.pixelSize: 14
                    leftPadding: 14
                    rightPadding: 14
                    background: Rectangle {
                        color: Theme.surface
                        radius: Theme.radius
                        border.color: searchInput.activeFocus ? Theme.mauve : Theme.surfaceAlt
                        border.width: 1
                    }
                    onTextChanged: root.applyFilter()
                    onAccepted: {
                        if (root.currentUrl !== "") root.setWallpaper(root.currentUrl)
                    }
                    Keys.onEscapePressed: root.close()
                    Keys.onLeftPressed: (event) => {
                        root.moveSelection(-1, 0)
                        event.accepted = true
                    }
                    Keys.onRightPressed: (event) => {
                        root.moveSelection(1, 0)
                        event.accepted = true
                    }
                    Keys.onUpPressed: (event) => {
                        root.moveSelection(0, -1)
                        event.accepted = true
                    }
                    Keys.onDownPressed: (event) => {
                        root.moveSelection(0, 1)
                        event.accepted = true
                    }
                    Keys.onReturnPressed: {
                        if (root.currentUrl !== "") root.setWallpaper(root.currentUrl)
                    }
                    Keys.onEnterPressed: {
                        if (root.currentUrl !== "") root.setWallpaper(root.currentUrl)
                    }
                }

                Rectangle {
                    id: closeBtn
                    width: 42; height: 42; radius: Theme.radius
                    color: closeMouse.containsMouse ? Theme.surfaceAlt : Theme.surface
                    Text { anchors.centerIn: parent; text: "\uF00D"; color: Theme.text; font.family: Theme.fontFamily; font.pixelSize: 14 }
                    MouseArea { id: closeMouse; anchors.fill: parent; hoverEnabled: true; onClicked: root.close() }
                }
            }

            Text {
                visible: grid.count === 0
                text: "No wallpapers found in " + root.wallDir
                color: Theme.overlay
                font.family: Theme.fontFamily
                font.pixelSize: 12
            }

            GridView {
                id: grid
                width: parent.width
                height: parent.height - searchInput.height - (grid.count === 0 ? 30 : 0) - parent.spacing
                cellWidth: Math.floor(width / 3)
                cellHeight: 170
                clip: true
                model: folderModel
                currentIndex: 0
                boundsBehavior: Flickable.StopAtBounds
                highlightFollowsCurrentItem: true
                keyNavigationEnabled: false

                onCurrentIndexChanged: root.syncCurrent()

                delegate: Item {
                    id: wallDelegate
                    required property string fileName
                    required property url fileUrl
                    required property int index
                    property string selectedUrl: fileUrl.toString()
                    width: grid.cellWidth
                    height: grid.cellHeight

                    Rectangle {
                        anchors.fill: parent
                        anchors.margins: 6
                        radius: Theme.radius
                        color: wallDelegate.index === grid.currentIndex ? Theme.surfaceAlt : (hover.containsMouse ? Theme.surface : Theme.bgAlt)
                        border.color: wallDelegate.index === grid.currentIndex ? Theme.teal : "transparent"
                        border.width: 2

                        Column {
                            anchors.fill: parent
                            anchors.margins: 8
                            spacing: 6

                            Rectangle {
                                width: parent.width
                                height: parent.height - 24
                                radius: Theme.radius - 4
                                color: Theme.bgSolid
                                clip: true

                                Image {
                                    anchors.fill: parent
                                    source: wallDelegate.fileUrl
                                    fillMode: Image.PreserveAspectCrop
                                    asynchronous: true
                                    sourceSize.width: 360
                                    cache: true
                                }
                            }

                            Text {
                                width: parent.width
                                text: wallDelegate.fileName
                                color: wallDelegate.index === grid.currentIndex ? Theme.teal : Theme.subtext
                                
                                font.pixelSize: 11
                                elide: Text.ElideMiddle
                                horizontalAlignment: Text.AlignHCenter
                            }
                        }

                        MouseArea {
                            id: hover
                            anchors.fill: parent
                            hoverEnabled: true
                            // Keyboard selection is authoritative; hovering only
                            // changes the highlight colour, clicking applies.
                            onClicked: root.setWallpaper(wallDelegate.fileUrl.toString())
                        }
                    }
                }
            }
        }
    }

    onIsOpenChanged: {
        if (isOpen) {
            searchInput.text = ""
            root.applyFilter()
            grid.currentIndex = 0
            root.syncCurrent()
            focusTimer.restart()
        }
    }

    Timer {
        id: focusTimer
        interval: 50
        onTriggered: searchInput.forceActiveFocus()
    }
}
