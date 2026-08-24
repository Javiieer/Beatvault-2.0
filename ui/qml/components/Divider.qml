import QtQuick

/// Horizontal or vertical divider line.
Item {
    id: root

    property bool   horizontal: true
    property color  color:      Colors.border
    property int    thickness:  1

    implicitWidth:  horizontal ? parent.width : thickness
    implicitHeight: horizontal ? thickness     : parent.height

    Rectangle {
        anchors.fill: parent
        color: root.color
    }
}
