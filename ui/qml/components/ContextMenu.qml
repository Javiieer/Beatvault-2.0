import QtQuick
import QtQuick.Controls.Basic as Controls

/// Context (right-click) menu.
Controls.Menu {
    id: root

    implicitWidth: 180

    // ── Background ───────────────────────────────────────────
    background: Rectangle {
        radius: Spacing.radiusSm
        color:  Colors.popover
        border.color: Colors.border
        border.width: 1

        layer.enabled: true
        layer.effect: null  // Drop shadow via layer if QtGraphicalEffects available
    }

    // ── Delegate ─────────────────────────────────────────────
    delegate: Controls.MenuItem {
        id: menuItem
        implicitHeight: Theme.contextMenuItemHeight
        implicitWidth:  root.implicitWidth

        contentItem: Row {
            spacing: Spacing.sm
            anchors { left: parent.left; leftMargin: Spacing.md; verticalCenter: parent.verticalCenter }

            Text {
                visible: menuItem.icon.source.toString().length > 0 || menuItem.icon.name.length > 0
                text:    menuItem.icon.name
                font.pixelSize: Fonts.base
                color: Colors.textSecondary
                anchors.verticalCenter: parent.verticalCenter
            }

            Text {
                text:  menuItem.text
                font.family:    Fonts.primary
                font.pixelSize: Fonts.base
                color: menuItem.enabled ? Colors.textPrimary : Colors.textDisabled
                anchors.verticalCenter: parent.verticalCenter
            }
        }

        background: Rectangle {
            radius: Spacing.radiusSm - 1
            anchors { fill: parent; margins: 2 }
            color: menuItem.highlighted ? Colors.hoverBg : "transparent"
            Behavior on color { ColorAnimation { duration: Theme.durationFast } }
        }
    }
}
