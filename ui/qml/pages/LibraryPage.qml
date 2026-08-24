import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic as Controls
import BeatVault

/// Main library page — track table with search, filters and multi-selection.
Item {
    id: root

    property var trackModel: null

    // ── Column definitions ───────────────────────────────────
    readonly property var columns: [
        { key: "artist",   label: "Artist",   width: 180, alignment: Qt.AlignLeft   },
        { key: "title",    label: "Title",    width: 200, alignment: Qt.AlignLeft   },
        { key: "album",    label: "Album",    width: 160, alignment: Qt.AlignLeft   },
        { key: "bpm",      label: "BPM",      width:  70, alignment: Qt.AlignRight  },
        { key: "key",      label: "Key",      width:  60, alignment: Qt.AlignCenter },
        { key: "duration", label: "Duration", width:  80, alignment: Qt.AlignRight  },
        { key: "analyzed", label: "✓",        width:  36, alignment: Qt.AlignCenter }
    ]

    // ── State ────────────────────────────────────────────────
    property string searchQuery:   ""
    property string activeFilter:  "all"
    property var    selectedRows:  []
    property int    playingRow:    -1

    signal trackActivated(var trackData)

    // ── Layout ───────────────────────────────────────────────
    Column {
        anchors.fill: parent
        spacing: 0

        // ── Toolbar ──────────────────────────────────────────
        Rectangle {
            width: parent.width
            height: 48
            color: Colors.primarySurface
            z: 1

            Rectangle {
                anchors { left: parent.left; right: parent.right; bottom: parent.bottom }
                height: 1; color: Colors.border
            }

            RowLayout {
                anchors {
                    fill: parent
                    leftMargin:  Spacing.lg
                    rightMargin: Spacing.lg
                }
                spacing: Spacing.md

                // Track count badge
                Text {
                    text: root.trackModel
                          ? root.trackModel.rowCount() + " tracks"
                          : "0 tracks"
                    font.family:    Fonts.primary
                    font.pixelSize: Fonts.sm
                    color: Colors.textSecondary
                }

                // Filter chips
                Row {
                    spacing: Spacing.xs
                    Layout.alignment: Qt.AlignVCenter

                    Repeater {
                        model: [
                            { key: "all",      label: "All"       },
                            { key: "analyzed", label: "Analyzed"  },
                            { key: "untagged", label: "Untagged"  }
                        ]

                        Rectangle {
                            height: 26
                            width:  filterLabel.implicitWidth + 16
                            radius: Spacing.radiusFull
                            color: root.activeFilter === modelData.key
                                   ? Qt.rgba(0, 0.85, 1, 0.15)
                                   : Colors.cardBackground
                            border.color: root.activeFilter === modelData.key
                                          ? Colors.accentCyan : Colors.border
                            border.width: 1
                            Behavior on color        { ColorAnimation { duration: Theme.durationFast } }
                            Behavior on border.color { ColorAnimation { duration: Theme.durationFast } }

                            Text {
                                id: filterLabel
                                anchors.centerIn: parent
                                text:  modelData.label
                                font.family:    Fonts.primary
                                font.pixelSize: Fonts.sm
                                color: root.activeFilter === modelData.key
                                       ? Colors.accentCyan : Colors.textSecondary
                                Behavior on color { ColorAnimation { duration: Theme.durationFast } }
                            }

                            MouseArea {
                                anchors.fill: parent
                                cursorShape: Qt.PointingHandCursor
                                onClicked: root.activeFilter = modelData.key
                            }
                        }
                    }
                }

                Item { Layout.fillWidth: true }

                // Selection info
                Text {
                    visible: root.selectedRows.length > 0
                    text: root.selectedRows.length + " selected"
                    font.family:    Fonts.primary
                    font.pixelSize: Fonts.sm
                    color: Colors.accentCyan
                }

                // Sort indicator
                Text {
                    text: "Sorted by " + (sortColumn || "none")
                    font.family:    Fonts.primary
                    font.pixelSize: Fonts.xs
                    color: Colors.textDisabled
                }
            }
        }

        // ── Table ─────────────────────────────────────────────
        Table {
            id: trackTable
            width:  parent.width
            height: parent.height - 48
            model:  root.trackModel
            columns: root.columns
            selectedRows: root.selectedRows
            playingRow: root.playingRow

            sortColumn: root.sortColumn
            sortAsc:    root.sortAsc

            onSelectionChanged: (rows) => root.selectedRows = rows
            onRowDoubleClicked: (row, data) => root.trackActivated(data)
            onSortRequested:    (col, asc) => { root.sortColumn = col; root.sortAsc = asc }
            onContextMenuRequested: (row, data, x, y) => {
                trackContextMenu.currentRow  = row
                trackContextMenu.currentData = data
                trackContextMenu.popup(x, y)
            }

            focus: true
        }
    }

    // ── Sort state ────────────────────────────────────────────
    property string sortColumn: "artist"
    property bool   sortAsc:    true

    // ── Context menu ─────────────────────────────────────────
    ContextMenu {
        id: trackContextMenu

        property int    currentRow:  -1
        property var    currentData: ({})

        Controls.Action {
            text: "▶  Play"
            onTriggered: root.trackActivated(trackContextMenu.currentData)
        }
        Controls.MenuSeparator {
            contentItem: Rectangle { height: 1; color: Colors.border }
        }
        Controls.Action {
            text: "⭐  Add to Playlist"
        }
        Controls.Action {
            text: "🔬  Analyze"
        }
        Controls.MenuSeparator {
            contentItem: Rectangle { height: 1; color: Colors.border }
        }
        Controls.Action {
            text: "🗑  Remove"
            onTriggered: {
                if (trackContextMenu.currentRow >= 0 && root.trackModel)
                    root.trackModel.removeTrack(trackContextMenu.currentRow)
            }
        }
    }

    // ── Keyboard shortcuts ────────────────────────────────────
    focus: true
    Keys.onPressed: (event) => {
        if (event.key === Qt.Key_F && event.modifiers & Qt.ControlModifier) {
            // forward to header search
            event.accepted = true
        } else if (event.key === Qt.Key_A && event.modifiers & Qt.ControlModifier) {
            trackTable.selectAll()
            event.accepted = true
        }
    }
}

