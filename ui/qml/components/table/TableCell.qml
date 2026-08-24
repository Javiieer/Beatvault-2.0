import QtQuick

/// Individual table cell.
Item {
    id: root

    property string text:      ""
    property int    alignment: Qt.AlignLeft
    property bool   highlight: false    // e.g., BPM/Key use accent color
    property bool   selected:  false
    property bool   isHeader:  false

    implicitHeight: isHeader ? Theme.tableHeaderHeight : Theme.tableRowHeight

    Text {
        anchors {
            left:           parent.left
            right:          parent.right
            verticalCenter: parent.verticalCenter
            leftMargin:     Spacing.md
            rightMargin:    Spacing.md
        }
        text:           root.text
        font.family:    Fonts.primary
        font.pixelSize: root.isHeader ? Fonts.sm : Fonts.base
        font.weight:    root.isHeader ? Fonts.weightSemibold : Fonts.weightRegular
        color: {
            if (root.isHeader)  return Colors.textSecondary
            if (root.highlight) return Colors.accentCyan
            if (root.selected)  return Colors.textPrimary
            return Colors.textPrimary
        }
        elide:      Text.ElideRight
        horizontalAlignment: root.alignment
    }
}
