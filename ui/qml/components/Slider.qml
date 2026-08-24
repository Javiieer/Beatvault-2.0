import QtQuick
import QtQuick.Controls.Basic as Controls

/// BeatVault styled slider.
Controls.Slider {
    id: root

    property color trackColor:    Colors.border
    property color fillColor:     Colors.accentCyan
    property color handleColor:   Colors.accentCyan

    implicitHeight: 20
    implicitWidth:  200

    background: Item {
        implicitHeight: 20

        // Track background
        Rectangle {
            anchors {
                left: parent.left
                right: parent.right
                verticalCenter: parent.verticalCenter
            }
            height: 4
            radius: 2
            color: root.trackColor
        }

        // Fill
        Rectangle {
            anchors {
                left: parent.left
                verticalCenter: parent.verticalCenter
            }
            width: root.visualPosition * parent.width
            height: 4
            radius: 2
            color: root.fillColor
        }
    }

    handle: Rectangle {
        x: root.leftPadding + root.visualPosition * (root.availableWidth - width)
        y: root.topPadding  + root.availableHeight / 2 - height / 2
        width:  14; height: 14
        radius: 7
        color: root.pressed ? Qt.lighter(root.handleColor, 1.3)
             : root.hovered ? Qt.lighter(root.handleColor, 1.15)
             : root.handleColor
        border.color: Qt.rgba(0,0,0,0.3)
        border.width: 1
        Behavior on color { ColorAnimation { duration: Theme.durationFast } }
    }
}
