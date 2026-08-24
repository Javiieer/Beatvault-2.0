import QtQuick

/// Virtualized table with multi-selection, sorting and context menus.
Item {
    id: root

    // ── Public API ───────────────────────────────────────────
    property var    model:        null
    property var    columns:      []          // [{key, label, width, alignment}]
    property var    selectedRows: []          // array of selected row indices
    property int    playingRow:   -1
    property string sortColumn:   ""
    property bool   sortAsc:      true

    signal rowDoubleClicked(int row, var rowData)
    signal selectionChanged(var selectedRows)
    signal contextMenuRequested(int row, var rowData, real x, real y)
    signal sortRequested(string column, bool ascending)

    // ── Key focus helpers ────────────────────────────────────
    function selectAll() {
        if (!root.model) return
        const sel = []
        for (let i = 0; i < root.model.rowCount(); ++i)
            sel.push(i)
        root.selectedRows = sel
        root.selectionChanged(sel)
    }

    function clearSelection() {
        root.selectedRows = []
        root.selectionChanged([])
    }

    function deleteSelected() {
        if (!root.model) return
        // delete in reverse order so indices stay valid
        const sorted = [...root.selectedRows].sort((a,b) => b - a)
        for (const idx of sorted)
            root.model.removeTrack(idx)
        clearSelection()
    }

    Keys.onPressed: (event) => {
        if (event.key === Qt.Key_A && event.modifiers & Qt.ControlModifier) {
            selectAll()
            event.accepted = true
        } else if (event.key === Qt.Key_Delete || event.key === Qt.Key_Backspace) {
            deleteSelected()
            event.accepted = true
        } else if (event.key === Qt.Key_Escape) {
            clearSelection()
            event.accepted = true
        }
    }

    // ── Layout ───────────────────────────────────────────────
    Column {
        anchors.fill: parent

        TableHeader {
            id: header
            width:      parent.width
            columns:    root.columns
            sortColumn: root.sortColumn
            sortAsc:    root.sortAsc
            onSortClicked: (col, asc) => root.sortRequested(col, asc)
        }

        ListView {
            id: listView
            width:  parent.width
            height: parent.height - header.height
            clip:   true

            model:     root.model
            delegate:  rowDelegate

            ScrollBar.vertical: ScrollBar {
                policy: ScrollBar.AsNeeded
                width: 8
                contentItem: Rectangle {
                    radius: 4
                    color:  Colors.border
                }
                background: Rectangle {
                    color: "transparent"
                }
            }

            // Keyboard handling
            focus: true
            Keys.forwardTo: [root]
        }
    }

    // ── Row delegate ─────────────────────────────────────────
    Component {
        id: rowDelegate

        TableRow {
            width:    listView.width
            rowIndex: index
            rowData:  root.model ? root.model.getTrack(index) : ({})
            columns:  root.columns
            selected: root.selectedRows.indexOf(index) !== -1
            isEven:   index % 2 === 0
            isPlaying: root.playingRow === index

            onClicked: (row, ctrl, shift) => {
                let sel = [...root.selectedRows]

                if (shift && sel.length > 0) {
                    // Range selection
                    const last = sel[sel.length - 1]
                    const lo = Math.min(row, last)
                    const hi = Math.max(row, last)
                    for (let i = lo; i <= hi; ++i)
                        if (!sel.includes(i)) sel.push(i)
                } else if (ctrl) {
                    // Toggle
                    const idx = sel.indexOf(row)
                    if (idx >= 0) sel.splice(idx, 1)
                    else          sel.push(row)
                } else {
                    // Single
                    sel = [row]
                }

                root.selectedRows = sel
                root.selectionChanged(sel)
            }

            onDoubleClicked: (row) => {
                root.rowDoubleClicked(row, root.model ? root.model.getTrack(row) : ({}))
            }

            onContextMenuRequested: (row, x, y) => {
                root.contextMenuRequested(row, root.model ? root.model.getTrack(row) : ({}), x, y)
            }
        }
    }
}
