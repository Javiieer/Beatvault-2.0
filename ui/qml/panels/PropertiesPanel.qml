import QtQuick

/// Editable properties panel (future: tag editing).
Item {
    id: root

    property var trackData: ({})
    signal trackUpdated(var updatedData)

    Rectangle {
        anchors.fill: parent
        color: Colors.primarySurface

        Rectangle {
            anchors { left: parent.left; top: parent.top; bottom: parent.bottom }
            width: 1; color: Colors.border
        }

        Column {
            anchors {
                fill:    parent
                margins: Spacing.lg
            }
            spacing: Spacing.md

            Text {
                text: "Properties"
                font.family:    Fonts.primary
                font.pixelSize: Fonts.base
                font.weight:    Fonts.weightSemibold
                color: Colors.textSecondary
            }

            Divider { width: parent.width }

            Text {
                text: "Select a track to edit its properties."
                font.family:    Fonts.primary
                font.pixelSize: Fonts.sm
                color: Colors.textDisabled
                visible: !root.trackData.title
                wrapMode: Text.WordWrap
                width: parent.width
            }
        }
    }
}
