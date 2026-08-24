import QtQuick
import QtQuick.Layouts

/// Waveform / detail view for a single track.
Item {
    id: root

    property var  trackData:  ({})    // {artist, title, bpm, key, duration}
    property bool isPlaying:  false
    property real playPosition: 0.0   // 0..1

    signal playClicked()
    signal pauseClicked()
    signal seeked(real position)

    Column {
        anchors.fill: parent
        spacing: 0

        // ── Track info bar ────────────────────────────────────
        Rectangle {
            width:  parent.width
            height: 44
            color:  Colors.primarySurface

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
                spacing: Spacing.xl

                Text {
                    text: root.trackData.artist ? root.trackData.artist + " — " + root.trackData.title : "No track loaded"
                    font.family:    Fonts.primary
                    font.pixelSize: Fonts.base
                    font.weight:    Fonts.weightSemibold
                    color: Colors.textPrimary
                    elide: Text.ElideRight
                    Layout.fillWidth: true
                }

                Row {
                    spacing: Spacing.xl

                    Repeater {
                        model: [
                            { label: "BPM",  value: root.trackData.bpm  ? root.trackData.bpm.toFixed(1) : "—" },
                            { label: "Key",  value: root.trackData.key  || "—"  },
                        ]

                        Column {
                            spacing: 2
                            Text {
                                text: modelData.label
                                font.family:    Fonts.primary
                                font.pixelSize: Fonts.xs
                                color: Colors.textDisabled
                            }
                            Text {
                                text: modelData.value
                                font.family:    Fonts.primary
                                font.pixelSize: Fonts.lg
                                font.weight:    Fonts.weightSemibold
                                color: Colors.accentCyan
                            }
                        }
                    }
                }
            }
        }

        // ── Waveform canvas area ──────────────────────────────
        Item {
            width: parent.width
            height: parent.height - 44

            // The full waveform component
            Waveform {
                anchors.fill: parent
                playPosition: root.playPosition
                onSeeked:     (pos) => root.seeked(pos)
            }
        }
    }
}
