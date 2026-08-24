import QtQuick

/// General-purpose card container with optional shadow glow.
Item {
    id: root

    property int   padding:     Spacing.cardPadding
    property color bgColor:     Colors.cardBackground
    property bool  interactive: false
    property bool  selected:    false

    default property alias content: contentArea.data

    implicitWidth:  200
    implicitHeight: contentArea.implicitHeight + padding * 2

    Rectangle {
        id: shadow
        anchors.fill: parent
        anchors.margins: -2
        radius: Spacing.radiusMd + 2
        color: "transparent"
        border.width: 1
        border.color: root.selected ? Colors.accentCyan
                     : Qt.rgba(0, 0, 0, 0)
        Behavior on border.color { ColorAnimation { duration: Theme.durationFast } }
    }

    Rectangle {
        id: bg
        anchors.fill: parent
        radius: Spacing.radiusMd
        color: {
            if (root.interactive && hoverArea.containsMouse)
                return Qt.lighter(root.bgColor, 1.08)
            return root.bgColor
        }
        border.color: root.selected ? Colors.accentCyan : Colors.border
        border.width: 1
        Behavior on color       { ColorAnimation { duration: Theme.durationFast } }
        Behavior on border.color { ColorAnimation { duration: Theme.durationFast } }
    }

    MouseArea {
        id: hoverArea
        anchors.fill: parent
        hoverEnabled: root.interactive
        acceptedButtons: Qt.NoButton
    }

    Item {
        id: contentArea
        anchors {
            fill: parent
            margins: root.padding
        }
    }
}
