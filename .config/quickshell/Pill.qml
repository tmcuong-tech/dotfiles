import QtQuick

Rectangle {
    id: root

    property bool hoverEnabled: true
    property color hoverColor: Qt.rgba(Theme.surfaceAlt.r, Theme.surfaceAlt.g, Theme.surfaceAlt.b, 0.95)
    property color baseColor: Qt.rgba(Theme.bg.r, Theme.bg.g, Theme.bg.b, 0.85)
    property alias content: contentRow.data
    readonly property bool hovered: mouse.containsMouse

    signal clicked()
    signal rightClicked()
    signal middleClicked()
    signal wheel(int deltaY)

    implicitHeight: 30
    implicitWidth: contentRow.implicitWidth + 24
    radius: height / 2
    color: hoverEnabled && mouse.containsMouse ? hoverColor : baseColor

    Behavior on color {
        ColorAnimation { duration: 120 }
    }

    Row {
        id: contentRow
        anchors.centerIn: parent
        spacing: 6
    }

    MouseArea {
        id: mouse
        anchors.fill: parent
        hoverEnabled: root.hoverEnabled
        acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
        onClicked: (event) => {
            if (event.button === Qt.LeftButton) root.clicked()
            else if (event.button === Qt.RightButton) root.rightClicked()
            else if (event.button === Qt.MiddleButton) root.middleClicked()
        }
        onWheel: (event) => root.wheel(event.angleDelta.y)
    }
}
