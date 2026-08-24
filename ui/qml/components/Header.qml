import QtQuick
import QtQuick.Layouts

/// App header / top navigation bar.
Item {
    id: root

    property string title:       "BeatVault 2.0"
    property bool   sidebarOpen: true

    signal menuToggled()
    signal searchRequested(string query)
    signal settingsClicked()

    implicitHeight: Theme.headerHeight

    Rectangle {
        anchors.fill: parent
        color: Colors.headerBg

        // Bottom border
        Rectangle {
            anchors { left: parent.left; right: parent.right; bottom: parent.bottom }
            height: 1
            color:  Colors.headerBorder
        }

        RowLayout {
            anchors {
                fill: parent
                leftMargin:  Spacing.md
                rightMargin: Spacing.lg
            }
            spacing: Spacing.md

            // ── Hamburger / Logo ──────────────────────────────
            Item {
                Layout.preferredWidth: root.sidebarOpen ? Theme.sidebarWidth - Spacing.md : Theme.sidebarCollapsed
                Layout.fillHeight: true
                Behavior on implicitWidth { NumberAnimation { duration: Theme.durationNormal; easing.type: Theme.easingDecelerate } }

                Row {
                    anchors { left: parent.left; verticalCenter: parent.verticalCenter }
                    spacing: Spacing.sm

                    // Hamburger toggle
                    Rectangle {
                        width: 32; height: 32
                        radius: Spacing.radiusSm
                        color: menuBtn.containsMouse ? Colors.hoverBg : "transparent"
                        Behavior on color { ColorAnimation { duration: Theme.durationFast } }

                        Column {
                            anchors.centerIn: parent
                            spacing: 4
                            Repeater {
                                model: 3
                                Rectangle {
                                    width: 16; height: 2
                                    radius: 1
                                    color: Colors.textSecondary
                                }
                            }
                        }

                        MouseArea {
                            id: menuBtn
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: root.menuToggled()
                        }
                    }

                    // Logo + title (only when sidebar open)
                    Row {
                        visible: root.sidebarOpen
                        spacing: 6
                        anchors.verticalCenter: parent.verticalCenter

                        Rectangle {
                            width: 22; height: 22
                            radius: 4
                            color: Colors.accentCyan
                            anchors.verticalCenter: parent.verticalCenter

                            Text {
                                anchors.centerIn: parent
                                text: "BV"
                                font.pixelSize: 9
                                font.weight: Fonts.weightBold
                                color: Colors.primaryDark
                            }
                        }

                        Text {
                            text: root.title
                            font.family:    Fonts.primary
                            font.pixelSize: Fonts.base
                            font.weight:    Fonts.weightSemibold
                            color: Colors.textPrimary
                            anchors.verticalCenter: parent.verticalCenter
                        }
                    }
                }
            }

            // ── Search ────────────────────────────────────────
            Rectangle {
                Layout.fillWidth:    true
                Layout.preferredHeight: 32
                radius: Spacing.radiusSm
                color:  searchInput.activeFocus ? Colors.primarySurface : Colors.cardBackground
                border.color: searchInput.activeFocus ? Colors.accentCyan : Colors.border
                border.width: 1
                Behavior on color        { ColorAnimation { duration: Theme.durationFast } }
                Behavior on border.color { ColorAnimation { duration: Theme.durationFast } }

                Row {
                    anchors {
                        left: parent.left
                        leftMargin: Spacing.sm
                        verticalCenter: parent.verticalCenter
                    }
                    spacing: Spacing.xs

                    Text {
                        text: "🔍"
                        font.pixelSize: Fonts.sm
                        color: Colors.textDisabled
                        anchors.verticalCenter: parent.verticalCenter
                    }

                    TextInput {
                        id: searchInput
                        width: parent.parent.width - 40
                        height: parent.parent.height
                        verticalAlignment: TextInput.AlignVCenter
                        font.family:    Fonts.primary
                        font.pixelSize: Fonts.base
                        color: Colors.textPrimary
                        selectionColor:   Colors.selectionBg
                        selectedTextColor: Colors.textPrimary

                        Text {
                            anchors.fill: parent
                            verticalAlignment: Text.AlignVCenter
                            text:  "Search tracks, artists, albums…"
                            font:  searchInput.font
                            color: Colors.textDisabled
                            visible: searchInput.text.length === 0
                        }

                        onTextChanged: root.searchRequested(text)

                        Keys.onPressed: (e) => {
                            if (e.key === Qt.Key_F && e.modifiers & Qt.ControlModifier) {
                                searchInput.forceActiveFocus()
                                e.accepted = true
                            }
                        }
                    }
                }

                Keys.forwardTo: [searchInput]
            }

            // ── Right actions ─────────────────────────────────
            Row {
                spacing: Spacing.xs
                Layout.alignment: Qt.AlignVCenter

                Repeater {
                    model: [
                        {glyph: "⚙", tip: "Settings"},
                        {glyph: "☰", tip: "Menu"}
                    ]

                    Rectangle {
                        width: 32; height: 32
                        radius: Spacing.radiusSm
                        color: iconMouse.containsMouse ? Colors.hoverBg : "transparent"
                        Behavior on color { ColorAnimation { duration: Theme.durationFast } }

                        Text {
                            anchors.centerIn: parent
                            text: modelData.glyph
                            font.pixelSize: Fonts.lg
                            color: iconMouse.containsMouse
                                   ? Colors.textPrimary : Colors.textSecondary
                            Behavior on color { ColorAnimation { duration: Theme.durationFast } }
                        }

                        MouseArea {
                            id: iconMouse
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: if (modelData.tip === "Settings") root.settingsClicked()
                        }
                    }
                }
            }
        }
    }
}
