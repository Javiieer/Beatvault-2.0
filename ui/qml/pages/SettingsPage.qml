import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic as Controls

/// Application settings page.
Item {
    id: root

    Controls.ScrollView {
        anchors.fill: parent
        contentWidth: availableWidth
        clip: true

        Column {
            width: parent.width
            padding: Spacing.xl
            spacing: Spacing.xl

            // ── Section: Appearance ───────────────────────────
            Text {
                text: "Appearance"
                font.family:    Fonts.primary
                font.pixelSize: Fonts.lg
                font.weight:    Fonts.weightSemibold
                color: Colors.textPrimary
            }

            Card {
                width: parent.width - Spacing.xl * 2

                Column {
                    width: parent.width
                    spacing: Spacing.md

                    SettingsRow {
                        label: "Theme"
                        description: "Application color scheme"
                        control: Row {
                            spacing: Spacing.xs
                            Repeater {
                                model: ["Dark (default)", "Dark Blue", "Dark Purple"]
                                Rectangle {
                                    height: 28
                                    width:  chipLabel.implicitWidth + 16
                                    radius: Spacing.radiusFull
                                    color:  index === 0 ? Qt.rgba(0,0.85,1,0.15) : Colors.cardBackground
                                    border.color: index === 0 ? Colors.accentCyan : Colors.border
                                    border.width: 1
                                    Text {
                                        id: chipLabel
                                        anchors.centerIn: parent
                                        text:  modelData
                                        font.family:    Fonts.primary
                                        font.pixelSize: Fonts.sm
                                        color: index === 0 ? Colors.accentCyan : Colors.textSecondary
                                    }
                                    MouseArea {
                                        anchors.fill: parent
                                        cursorShape: Qt.PointingHandCursor
                                    }
                                }
                            }
                        }
                    }

                    Divider {}

                    SettingsRow {
                        label: "Sidebar width"
                        description: "Default sidebar width in pixels"
                        control: TextField {
                            width: 80
                            text: "220"
                        }
                    }
                }
            }

            // ── Section: Library ──────────────────────────────
            Text {
                text: "Library"
                font.family:    Fonts.primary
                font.pixelSize: Fonts.lg
                font.weight:    Fonts.weightSemibold
                color: Colors.textPrimary
            }

            Card {
                width: parent.width - Spacing.xl * 2

                Column {
                    width: parent.width
                    spacing: Spacing.md

                    SettingsRow {
                        label: "Music folders"
                        description: "Folders scanned for tracks"
                        control: Button {
                            text: "Add Folder"
                            variant: "primary"
                        }
                    }

                    Divider {}

                    SettingsRow {
                        label: "Auto-analyze"
                        description: "Automatically analyze tracks on import"
                        control: ToggleSwitch {}
                    }
                }
            }

            // ── Section: Analysis ─────────────────────────────
            Text {
                text: "Analysis"
                font.family:    Fonts.primary
                font.pixelSize: Fonts.lg
                font.weight:    Fonts.weightSemibold
                color: Colors.textPrimary
            }

            Card {
                width: parent.width - Spacing.xl * 2

                Column {
                    width: parent.width
                    spacing: Spacing.md

                    SettingsRow {
                        label: "BPM Range"
                        description: "Min–Max BPM to detect"
                        control: Row {
                            spacing: Spacing.sm
                            TextField { width: 60; text: "60"  }
                            Text { text: "–"; color: Colors.textSecondary; anchors.verticalCenter: parent.verticalCenter }
                            TextField { width: 60; text: "200" }
                        }
                    }

                    Divider {}

                    SettingsRow {
                        label: "Key detection"
                        description: "Enable musical key detection"
                        control: ToggleSwitch { checked: true }
                    }
                }
            }
        }
    }
}

// ── Helper: settings row ──────────────────────────────────────────────────────
component SettingsRow: Item {
    property string label:       ""
    property string description: ""
    property alias  control:     controlSlot.data

    width: parent ? parent.width : 400
    height: 52

    Text {
        anchors { left: parent.left; verticalCenter: parent.verticalCenter }
        text: label
        font.family:    Fonts.primary
        font.pixelSize: Fonts.base
        color: Colors.textPrimary
    }

    Text {
        anchors { left: parent.left; top: parent.top; topMargin: 30 }
        text: description
        font.family:    Fonts.primary
        font.pixelSize: Fonts.xs
        color: Colors.textDisabled
    }

    Item {
        id: controlSlot
        anchors { right: parent.right; verticalCenter: parent.verticalCenter }
    }
}

// ── Helper: toggle switch ─────────────────────────────────────────────────────
component ToggleSwitch: Item {
    property bool checked: false
    signal toggled(bool checked)

    width: 40; height: 22

    Rectangle {
        anchors.fill: parent
        radius: height / 2
        color: parent.checked ? Qt.rgba(0, 0.85, 1, 0.3) : Colors.border
        border.color: parent.checked ? Colors.accentCyan : Colors.borderLight
        border.width: 1
        Behavior on color        { ColorAnimation { duration: Theme.durationFast } }
        Behavior on border.color { ColorAnimation { duration: Theme.durationFast } }

        Rectangle {
            width: 16; height: 16
            radius: 8
            anchors.verticalCenter: parent.verticalCenter
            x: parent.parent.checked ? parent.width - width - 3 : 3
            color: parent.parent.checked ? Colors.accentCyan : Colors.textDisabled
            Behavior on x     { NumberAnimation { duration: Theme.durationNormal; easing.type: Theme.easingDecelerate } }
            Behavior on color { ColorAnimation  { duration: Theme.durationFast } }
        }
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: {
            parent.checked = !parent.checked
            parent.toggled(parent.checked)
        }
    }
}

