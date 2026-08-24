import QtQuick
import QtQuick.Controls.Basic as Controls

/// Modal dialog container.
Controls.Dialog {
    id: root

    property string subtitle: ""

    modal: true
    implicitWidth:  480
    implicitHeight: contentItem.implicitHeight + header.implicitHeight + footer.implicitHeight + Spacing.xl

    background: Rectangle {
        radius: Spacing.radiusMd
        color:  Colors.cardBackground
        border.color: Colors.border
        border.width: 1
    }

    header: Item {
        implicitHeight: 52

        Rectangle {
            anchors { left: parent.left; right: parent.right; bottom: parent.bottom }
            height: 1
            color: Colors.border
        }

        Text {
            anchors {
                left: parent.left
                leftMargin: Spacing.lg
                verticalCenter: parent.verticalCenter
            }
            text:  root.title
            font.family:    Fonts.primary
            font.pixelSize: Fonts.lg
            font.weight:    Fonts.weightSemibold
            color: Colors.textPrimary
        }

        // Close button
        Rectangle {
            width: 28; height: 28
            radius: Spacing.radiusSm
            anchors {
                right: parent.right
                rightMargin: Spacing.md
                verticalCenter: parent.verticalCenter
            }
            color: closeBtn.containsMouse ? Colors.hoverBg : "transparent"
            Behavior on color { ColorAnimation { duration: Theme.durationFast } }

            Text {
                anchors.centerIn: parent
                text: "✕"
                font.pixelSize: Fonts.sm
                color: Colors.textSecondary
            }

            MouseArea {
                id: closeBtn
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: root.close()
            }
        }
    }

    // Overlay
    Overlay.modal: Rectangle {
        color: Colors.overlay
    }

    enter: Transition {
        NumberAnimation { property: "opacity"; from: 0.0; to: 1.0; duration: Theme.durationNormal }
        NumberAnimation { property: "scale";   from: 0.92; to: 1.0; duration: Theme.durationNormal; easing.type: Theme.easingDecelerate }
    }
    exit: Transition {
        NumberAnimation { property: "opacity"; from: 1.0; to: 0.0; duration: Theme.durationFast }
    }
}
