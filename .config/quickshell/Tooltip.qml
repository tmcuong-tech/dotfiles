pragma ComponentBehavior: Bound
import QtQuick
import Quickshell

// Reusable bar tooltip. Anchors itself directly below the hovered item and
// renders either a metric panel (CPU, RAM, volume, ...) or a small calendar
// with today's date highlighted in mauve and underlined.
PopupWindow {
    id: root

    property Item anchorItem
    property string mode: "metric" // "metric" | "calendar"

    // Metric mode
    property string title: ""
    property string value: ""
    property string detail: ""
    property color accent: Theme.mauve
    property real progress: -1

    // Calendar mode
    property date today: new Date()

    readonly property var dayShort: ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"]
    readonly property var monthLong: [
        "January", "February", "March", "April", "May", "June",
        "July", "August", "September", "October", "November", "December"
    ]
    readonly property int firstWeekday: (new Date(today.getFullYear(), today.getMonth(), 1).getDay() + 6) % 7
    readonly property int daysInMonth: new Date(today.getFullYear(), today.getMonth() + 1, 0).getDate()
    readonly property string monthLabel: monthLong[today.getMonth()] + " " + today.getFullYear()
    readonly property string footerLabel: dayShort[today.getDay()] + " " + pad2(today.getDate()) + " "
        + pad2(today.getMonth() + 1) + " " + today.getFullYear() + " "
        + pad2(today.getHours()) + ":" + pad2(today.getMinutes())

    readonly property int padX: 14
    readonly property int padY: 12

    visible: false
    color: "transparent"
    grabFocus: false
    implicitWidth: mode === "calendar"
        ? Math.max(calendarColumn.implicitWidth, 208) + padX * 2
        : 188
    implicitHeight: (mode === "calendar" ? calendarColumn.implicitHeight : metricColumn.implicitHeight) + padY * 2

    anchor.item: root.anchorItem
    anchor.edges: Edges.Bottom
    anchor.gravity: Edges.Bottom
    anchor.margins.top: 7
    anchor.adjustment: PopupAdjustment.Slide

    function pad2(n) {
        return n < 10 ? "0" + n : "" + n
    }

    Timer {
        interval: 30000
        running: root.visible
        repeat: true
        triggeredOnStart: true
        onTriggered: root.today = new Date()
    }

    Rectangle {
        anchors.fill: parent
        radius: 10
        color: Qt.rgba(Theme.bgAlt.r, Theme.bgAlt.g, Theme.bgAlt.b, 0.98)
        border.width: 1
        border.color: Theme.surface
    }

    // ----- Metric panel -----
    Column {
        id: metricColumn
        anchors.centerIn: parent
        visible: root.mode === "metric"
        width: 188 - root.padX * 2
        spacing: 5

        Text {
            text: root.title
            visible: text !== ""
            color: Theme.subtext
            font.family: Theme.fontFamily
            font.pixelSize: 10
            font.bold: true
        }

        Text {
            text: root.value
            color: root.accent
            font.family: Theme.fontFamily
            font.pixelSize: 22
            font.bold: true
        }

        Rectangle {
            visible: root.progress >= 0
            width: parent.width
            height: 4
            radius: 2
            color: Theme.surface

            Rectangle {
                width: parent.width * Math.max(0, Math.min(1, root.progress))
                height: parent.height
                radius: 2
                color: root.accent
            }
        }

        Text {
            text: root.detail
            visible: text !== ""
            width: parent.width
            color: Theme.subtext
            font.family: Theme.fontFamily
            font.pixelSize: 10
            wrapMode: Text.WordWrap
        }
    }

    // ----- Calendar panel -----
    Column {
        id: calendarColumn
        anchors.centerIn: parent
        visible: root.mode === "calendar"
        spacing: 6

        Text {
            text: root.monthLabel
            color: Theme.text
            font.family: Theme.fontFamily
            font.pixelSize: 13
            font.bold: true
        }

        Row {
            spacing: 2

            Repeater {
                model: ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]

                delegate: Text {
                    id: dayHeader
                    required property string modelData
                    width: 28
                    horizontalAlignment: Text.AlignHCenter
                    text: dayHeader.modelData
                    color: Theme.subtext
                    font.family: Theme.fontFamily
                    font.pixelSize: 9
                    font.bold: true
                }
            }
        }

        Grid {
            columns: 7
            columnSpacing: 2
            rowSpacing: 2

            Repeater {
                model: 42

                delegate: Item {
                    id: dayCell
                    required property int index
                    readonly property int day: dayCell.index - root.firstWeekday + 1
                    readonly property bool valid: day >= 1 && day <= root.daysInMonth
                    readonly property bool todayCell: valid && day === root.today.getDate()

                    width: 28
                    height: 24

                    Rectangle {
                        anchors.fill: parent
                        radius: 6
                        color: dayCell.todayCell ? Qt.rgba(Theme.mauve.r, Theme.mauve.g, Theme.mauve.b, 0.16) : "transparent"
                    }

                    Text {
                        anchors.centerIn: parent
                        text: dayCell.valid ? String(dayCell.day) : ""
                        color: dayCell.todayCell ? Theme.mauve : Theme.text
                        font.family: Theme.fontFamily
                        font.pixelSize: 11
                        font.bold: dayCell.todayCell
                        font.underline: dayCell.todayCell
                    }
                }
            }
        }

        Text {
            text: root.footerLabel
            color: Theme.subtext
            font.family: Theme.fontFamily
            font.pixelSize: 10
        }
    }
}
