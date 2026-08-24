import QtQuick

/// Table header row — emits sortClicked(column, ascending).
Item {
    id: root

    property var    columns:   []          // [{key, label, width, resizable}]
    property string sortColumn: ""
    property bool   sortAsc:    true

    signal sortClicked(string column, bool ascending)

    implicitHeight: Theme.tableHeaderHeight

    Rectangle {
        anchors.fill: parent
        color: Colors.primarySurface
        border.color: Colors.border
        border.width: 0

        // Bottom border
        Rectangle {
            anchors { left: parent.left; right: parent.right; bottom: parent.bottom }
            height: 1
            color:  Colors.border
        }
    }

    Row {
        anchors.fill: parent

        Repeater {
            model: root.columns

            Item {
                width:  modelData.width
                height: root.height

                // Hover
                Rectangle {
                    anchors.fill: parent
                    color: headerMouse.containsMouse ? Colors.hoverBg : "transparent"
                    Behavior on color { ColorAnimation { duration: Theme.durationFast } }
                }

                Text {
                    anchors {
                        left:           parent.left
                        right:          sortIcon.left
                        verticalCenter: parent.verticalCenter
                        leftMargin:     Spacing.md
                    }
                    text:           modelData.label
                    font.family:    Fonts.primary
                    font.pixelSize: Fonts.sm
                    font.weight:    Fonts.weightSemibold
                    color: root.sortColumn === modelData.key
                           ? Colors.accentCyan
                           : Colors.textSecondary
                    elide: Text.ElideRight
                }

                Text {
                    id: sortIcon
                    anchors {
                        right:          parent.right
                        verticalCenter: parent.verticalCenter
                        rightMargin:    Spacing.sm
                    }
                    visible: root.sortColumn === modelData.key
                    text:    root.sortAsc ? "↑" : "↓"
                    font.pixelSize: Fonts.xs
                    color: Colors.accentCyan
                }

                // Vertical separator
                Rectangle {
                    anchors { right: parent.right; top: parent.top; bottom: parent.bottom }
                    width: 1
                    color: Colors.border
                }

                MouseArea {
                    id: headerMouse
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: {
                        const asc = root.sortColumn === modelData.key
                                    ? !root.sortAsc : true
                        root.sortClicked(modelData.key, asc)
                    }
                }
            }
        }
    }
}
