import QtQuick

/// Collapsible sidebar navigation.
Item {
    id: root

    property bool expanded: true
    property int  currentIndex: 0

    signal itemSelected(int index)

    implicitWidth: expanded ? Theme.sidebarWidth : Theme.sidebarCollapsed

    Behavior on implicitWidth {
        NumberAnimation { duration: Theme.durationNormal; easing.type: Theme.easingDecelerate }
    }

    // ── Nav items definition ─────────────────────────────────
    readonly property var navItems: [
        { glyph: "🎵", label: "Library",     section: "library"    },
        { glyph: "📁", label: "Folders",     section: "folders"    },
        { glyph: "🎶", label: "Playlists",   section: "playlists"  },
        { glyph: "🎸", label: "Genres",      section: "genres"     },
        { glyph: "─",  label: "",            section: "divider1",  isDivider: true },
        { glyph: "🔬", label: "Analyze",     section: "analyze"    },
        { glyph: "📊", label: "Diagnostics", section: "diagnostics"},
        { glyph: "─",  label: "",            section: "divider2",  isDivider: true },
        { glyph: "⚙",  label: "Settings",   section: "settings"   }
    ]

    Rectangle {
        anchors.fill: parent
        color: Colors.sidebarBg

        // Right border
        Rectangle {
            anchors { right: parent.right; top: parent.top; bottom: parent.bottom }
            width: 1
            color: Colors.border
        }

        Column {
            anchors {
                top:    parent.top
                left:   parent.left
                right:  parent.right
                topMargin: Spacing.sm
            }
            spacing: 2

            Repeater {
                model: root.navItems

                Loader {
                    width: parent.width
                    sourceComponent: modelData.isDivider ? dividerComp : navItemComp
                    property var itemData: modelData
                    property int itemIndex: index
                }
            }
        }
    }

    // ── Item delegate ────────────────────────────────────────
    Component {
        id: navItemComp

        Item {
            id: navItem
            width:  parent.width
            height: 40

            property bool isActive: root.currentIndex === itemIndex

            Rectangle {
                anchors.fill: parent
                anchors.leftMargin: Spacing.xs
                anchors.rightMargin: Spacing.xs
                radius: Spacing.radiusSm
                color: {
                    if (navItem.isActive)              return Colors.sidebarActive
                    if (navItemMouse.containsMouse)    return Colors.hoverBg
                    return "transparent"
                }
                Behavior on color { ColorAnimation { duration: Theme.durationFast } }
            }

            // Active left indicator
            Rectangle {
                visible: navItem.isActive
                width: 3
                height: 20
                radius: Spacing.radiusFull
                anchors { left: parent.left; leftMargin: 2; verticalCenter: parent.verticalCenter }
                color: Colors.accentCyan

                Behavior on opacity { NumberAnimation { duration: Theme.durationFast } }
            }

            Row {
                anchors {
                    left: parent.left
                    leftMargin: root.expanded ? Spacing.lg : Spacing.md
                    verticalCenter: parent.verticalCenter
                }
                spacing: Spacing.sm

                Text {
                    text: itemData.glyph
                    font.pixelSize: Fonts.lg
                    color: navItem.isActive ? Colors.accentCyan : Colors.textSecondary
                    Behavior on color { ColorAnimation { duration: Theme.durationFast } }
                }

                Text {
                    visible: root.expanded
                    text:    itemData.label
                    font.family:    Fonts.primary
                    font.pixelSize: Fonts.base
                    font.weight:    navItem.isActive ? Fonts.weightSemibold : Fonts.weightRegular
                    color: navItem.isActive ? Colors.textPrimary : Colors.textSecondary
                    Behavior on color { ColorAnimation { duration: Theme.durationFast } }
                    opacity: root.expanded ? 1.0 : 0.0
                    Behavior on opacity { NumberAnimation { duration: Theme.durationFast } }
                }
            }

            MouseArea {
                id: navItemMouse
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: {
                    root.currentIndex = itemIndex
                    root.itemSelected(itemIndex)
                }
            }
        }
    }

    // ── Divider ──────────────────────────────────────────────
    Component {
        id: dividerComp

        Item {
            width:  parent.width
            height: 16

            Rectangle {
                anchors {
                    left:   parent.left
                    right:  parent.right
                    verticalCenter: parent.verticalCenter
                    leftMargin:  Spacing.md
                    rightMargin: Spacing.md
                }
                height: 1
                color:  Colors.border
                visible: root.expanded
            }
        }
    }
}
