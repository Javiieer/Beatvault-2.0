import QtQuick

/// Status / label badge — variant: "default" | "success" | "warning" | "error" | "info"
Item {
    id: root

    property string text:    ""
    property string variant: "default"  // default | success | warning | error | info

    implicitWidth:  label.implicitWidth + 12
    implicitHeight: 18

    readonly property color _bg: {
        switch (variant) {
        case "success": return Qt.rgba(0, 1, 0.53, 0.15)
        case "warning": return Qt.rgba(1, 0.84, 0, 0.15)
        case "error":   return Qt.rgba(1, 0.27, 0.4, 0.15)
        case "info":    return Qt.rgba(0, 0.85, 1, 0.15)
        default:        return Colors.border
        }
    }

    readonly property color _fg: {
        switch (variant) {
        case "success": return Colors.accentGreen
        case "warning": return Colors.accentYellow
        case "error":   return Colors.accentRed
        case "info":    return Colors.accentCyan
        default:        return Colors.textSecondary
        }
    }

    Rectangle {
        anchors.fill: parent
        radius: Spacing.radiusFull
        color: root._bg
        border.color: root._fg
        border.width: 1
        opacity: 0.8
    }

    Text {
        id: label
        anchors.centerIn: parent
        text:  root.text
        font.family:    Fonts.primary
        font.pixelSize: Fonts.xs
        font.weight:    Fonts.weightSemibold
        color: root._fg
    }
}
