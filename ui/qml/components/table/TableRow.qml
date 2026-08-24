import QtQuick

/// Single virtualized table row with hover, selection and context-menu support.
Item {
    id: root

    property var    rowData:     ({})     // object with field values
    property var    columns:     []       // same column defs as TableHeader
    property bool   selected:    false
    property bool   isEven:      false    // for alternating row tint
    property int    rowIndex:    -1
    property bool   isPlaying:   false

    signal clicked(int row, bool ctrl, bool shift)
    signal doubleClicked(int row)
    signal contextMenuRequested(int row, real x, real y)

    implicitHeight: Theme.tableRowHeight

    // ── Background ───────────────────────────────────────────
    Rectangle {
        anchors.fill: parent
        color: {
            if (root.selected)         return Colors.selectionBg
            if (rowHover.containsMouse) return Colors.hoverBg
            if (root.isEven)            return Qt.rgba(1,1,1,0.015)
            return "transparent"
        }
        Behavior on color { ColorAnimation { duration: Theme.durationFast } }
    }

    // Playing indicator stripe
    Rectangle {
        visible: root.isPlaying
        width:   3
        anchors { left: parent.left; top: parent.top; bottom: parent.bottom }
        color: Colors.accentCyan
    }

    // Bottom border
    Rectangle {
        anchors { left: parent.left; right: parent.right; bottom: parent.bottom }
        height: 1
        color:  Colors.divider
        opacity: 0.5
    }

    // ── Cells ────────────────────────────────────────────────
    Row {
        anchors.fill: parent

        Repeater {
            model: root.columns

            TableCell {
                width:     modelData.width
                height:    root.height
                text:      root.rowData[modelData.key] !== undefined
                           ? String(root.rowData[modelData.key])
                           : "—"
                highlight: modelData.key === "bpm" || modelData.key === "key"
                selected:  root.selected
                alignment: modelData.alignment || Qt.AlignLeft
            }
        }
    }

    // ── Interaction ──────────────────────────────────────────
    MouseArea {
        id: rowHover
        anchors.fill: parent
        hoverEnabled: true
        acceptedButtons: Qt.LeftButton | Qt.RightButton

        onClicked: (mouse) => {
            if (mouse.button === Qt.RightButton) {
                root.contextMenuRequested(root.rowIndex,
                    root.x + mouse.x,
                    root.y + mouse.y)
            } else {
                root.clicked(root.rowIndex,
                    mouse.modifiers & Qt.ControlModifier,
                    mouse.modifiers & Qt.ShiftModifier)
            }
        }

        onDoubleClicked: root.doubleClicked(root.rowIndex)
    }
}
