import QtQuick
import QtQuick.Controls.Basic as Controls

/// BeatVault Button — variant: "default" | "primary" | "danger" | "icon" | "ghost"
Controls.Button {
    id: root

    property string variant: "default"  // default | primary | danger | icon | ghost
    property bool   loading: false

    implicitHeight: variant === "icon" ? 34 : 34
    implicitWidth:  variant === "icon" ? 34 : Math.max(contentItem.implicitWidth + 32, 80)

    hoverEnabled: true
    enabled: !loading

    // ── Visuals ──────────────────────────────────────────────
    background: Rectangle {
        id: bg
        radius: Spacing.radiusSm
        color: {
            if (!root.enabled)         return Colors.buttonDefault
            if (root.pressed)          return Qt.darker(baseColor, 1.15)
            if (root.hovered)          return Qt.lighter(baseColor, 1.12)
            return baseColor
        }
        border.color: {
            if (root.variant === "primary") return Qt.lighter(Colors.accentCyan, 1.1)
            if (root.variant === "danger")  return Qt.lighter(Colors.accentRed, 1.1)
            return Colors.border
        }
        border.width: 1

        property color baseColor: {
            switch (root.variant) {
            case "primary": return Qt.rgba(0, 0.85, 1.0, 0.15)
            case "danger":  return Qt.rgba(1, 0.27, 0.40, 0.15)
            case "icon":    return "transparent"
            case "ghost":   return "transparent"
            default:        return Colors.buttonDefault
            }
        }

        Behavior on color { ColorAnimation { duration: Theme.durationFast } }
    }

    contentItem: Item {
        implicitWidth:  row.implicitWidth
        implicitHeight: row.implicitHeight

        Row {
            id: row
            anchors.centerIn: parent
            spacing: 6

            // Loading spinner
            Rectangle {
                visible: root.loading
                width:  14; height: 14
                radius: 7
                color: "transparent"
                border.width: 2
                border.color: textLabel.color
                anchors.verticalCenter: parent.verticalCenter

                RotationAnimator on rotation {
                    running: root.loading
                    from: 0; to: 360
                    duration: 800
                    loops: Animation.Infinite
                }
            }

            Text {
                id: textLabel
                text:  root.text
                visible: !root.loading || root.text.length > 0
                font.family:    Fonts.primary
                font.pixelSize: Fonts.base
                font.weight:    Fonts.weightMedium
                color: {
                    if (!root.enabled)             return Colors.textDisabled
                    if (root.variant === "primary") return Colors.accentCyan
                    if (root.variant === "danger")  return Colors.accentRed
                    return Colors.textPrimary
                }
                anchors.verticalCenter: parent.verticalCenter
                Behavior on color { ColorAnimation { duration: Theme.durationFast } }
            }
        }
    }
}
