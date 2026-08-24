import QtQuick
import QtQuick.Layouts

/// Side panel showing details for the selected track.
Item {
    id: root

    property var trackData: ({})

    Rectangle {
        anchors.fill: parent
        color: Colors.primarySurface

        Rectangle {
            anchors { left: parent.left; top: parent.top; bottom: parent.bottom }
            width: 1; color: Colors.border
        }

        Column {
            anchors {
                fill:    parent
                margins: Spacing.lg
            }
            spacing: Spacing.md

            Text {
                text: "Track Details"
                font.family:    Fonts.primary
                font.pixelSize: Fonts.base
                font.weight:    Fonts.weightSemibold
                color: Colors.textSecondary
            }

            Divider { width: parent.width }

            Repeater {
                model: [
                    { label: "Title",    key: "title"    },
                    { label: "Artist",   key: "artist"   },
                    { label: "Album",    key: "album"    },
                    { label: "BPM",      key: "bpm"      },
                    { label: "Key",      key: "key"      },
                    { label: "Duration", key: "duration" },
                    { label: "Path",     key: "path"     }
                ]

                Column {
                    width: parent.width
                    spacing: 2

                    Text {
                        text: modelData.label
                        font.family:    Fonts.primary
                        font.pixelSize: Fonts.xs
                        color: Colors.textDisabled
                    }
                    Text {
                        text: {
                            const val = root.trackData[modelData.key]
                            if (val === undefined || val === null) return "—"
                            if (modelData.key === "bpm") return (typeof val === "number") ? val.toFixed(1) : val
                            return String(val)
                        }
                        font.family:    Fonts.primary
                        font.pixelSize: Fonts.sm
                        color: (modelData.key === "bpm" || modelData.key === "key")
                               ? Colors.accentCyan : Colors.textPrimary
                        elide: Text.ElideRight
                        width: parent.width
                    }
                }
            }
        }
    }
}
