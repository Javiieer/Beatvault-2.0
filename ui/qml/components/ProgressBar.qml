import QtQuick
import QtQuick.Controls.Basic as Controls

/// BeatVault progress bar.
Controls.ProgressBar {
    id: root

    property color trackColor: Colors.border
    property color fillColor:  Colors.accentCyan
    property bool  animated:   false

    implicitHeight: 6
    implicitWidth:  200

    background: Rectangle {
        radius: height / 2
        color:  root.trackColor
    }

    contentItem: Item {
        Rectangle {
            width:  root.indeterminate ? parent.width * 0.4 : root.visualPosition * parent.width
            height: parent.height
            radius: height / 2
            color:  root.fillColor

            x: root.indeterminate ? indeterminateAnim.x : 0

            NumberAnimation {
                id: indeterminateAnim
                target:   parent
                property: "x"
                running:  root.indeterminate
                from:     -parent.width * 0.4
                to:        root.width
                duration:  1200
                loops:     Animation.Infinite
                easing.type: Easing.InOutSine
            }
        }
    }
}
