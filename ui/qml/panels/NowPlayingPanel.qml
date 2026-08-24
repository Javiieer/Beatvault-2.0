import QtQuick
import QtQuick.Layouts

/// Bottom now-playing / transport panel.
Item {
    id: root

    property var  trackData:    ({})     // current track
    property bool isPlaying:    false
    property real playPosition: 0.0      // 0..1
    property real volume:       0.8

    signal playClicked()
    signal pauseClicked()
    signal stopClicked()
    signal prevClicked()
    signal nextClicked()
    signal seeked(real position)
    signal volumeAdjusted(real value)

    implicitHeight: Theme.playerHeight

    Rectangle {
        anchors.fill: parent
        color: Colors.primarySurface

        // Top border
        Rectangle {
            anchors { left: parent.left; right: parent.right; top: parent.top }
            height: 1; color: Colors.border
        }

        Column {
            anchors.fill: parent
            spacing: 0

            // ── Waveform strip ────────────────────────────────
            Item {
                width:  parent.width
                height: 60

                Waveform {
                    anchors.fill: parent
                    playPosition: root.playPosition
                    bpm: root.trackData.bpm || 128
                    bgColor: Colors.primarySurface
                    onSeeked: (pos) => root.seeked(pos)
                }
            }

            // ── Transport controls ────────────────────────────
            Rectangle {
                width: parent.width
                height: parent.height - 60
                color: "transparent"

                RowLayout {
                    anchors {
                        fill:         parent
                        leftMargin:   Spacing.lg
                        rightMargin:  Spacing.lg
                    }
                    spacing: Spacing.md

                    // Track info
                    Column {
                        Layout.preferredWidth: 220
                        spacing: 2

                        Text {
                            text: root.trackData.title || "No track loaded"
                            font.family:    Fonts.primary
                            font.pixelSize: Fonts.base
                            font.weight:    Fonts.weightSemibold
                            color: Colors.textPrimary
                            elide: Text.ElideRight
                            width: parent.width
                        }
                        Text {
                            text: root.trackData.artist || ""
                            font.family:    Fonts.primary
                            font.pixelSize: Fonts.sm
                            color: Colors.textSecondary
                            elide: Text.ElideRight
                            width: parent.width
                        }
                    }

                    Item { Layout.fillWidth: true }

                    // Transport buttons
                    Row {
                        spacing: Spacing.sm
                        Layout.alignment: Qt.AlignVCenter

                        Repeater {
                            model: [
                                { glyph: "⏮",  sig: "prev"  },
                                { glyph: root.isPlaying ? "⏸" : "▶", sig: "play" },
                                { glyph: "⏭",  sig: "next"  }
                            ]

                            Rectangle {
                                width:  modelData.sig === "play" ? 44 : 36
                                height: modelData.sig === "play" ? 44 : 36
                                radius: width / 2
                                color: {
                                    if (modelData.sig === "play")
                                        return tbMouse.containsMouse ? Qt.lighter(Colors.accentCyan, 1.1) : Colors.accentCyan
                                    return tbMouse.containsMouse ? Colors.hoverBg : "transparent"
                                }
                                border.color: modelData.sig !== "play" ? Colors.border : "transparent"
                                border.width: 1
                                Behavior on color { ColorAnimation { duration: Theme.durationFast } }

                                Text {
                                    anchors.centerIn: parent
                                    text: modelData.glyph
                                    font.pixelSize: modelData.sig === "play" ? Fonts.xl : Fonts.lg
                                    color: modelData.sig === "play" ? Colors.primaryDark : Colors.textPrimary
                                }

                                MouseArea {
                                    id: tbMouse
                                    anchors.fill: parent
                                    hoverEnabled: true
                                    cursorShape: Qt.PointingHandCursor
                                    onClicked: {
                                        if (modelData.sig === "play") {
                                            root.isPlaying ? root.pauseClicked() : root.playClicked()
                                        } else if (modelData.sig === "prev") {
                                            root.prevClicked()
                                        } else {
                                            root.nextClicked()
                                        }
                                    }
                                }
                            }
                        }
                    }

                    Item { Layout.fillWidth: true }

                    // BPM / Key badges
                    Row {
                        spacing: Spacing.md
                        visible: root.trackData.bpm !== undefined

                        Column {
                            spacing: 2
                            Text {
                                text: "BPM"
                                font.pixelSize: Fonts.xs
                                color: Colors.textDisabled
                            }
                            Text {
                                text: root.trackData.bpm ? root.trackData.bpm.toFixed(1) : "—"
                                font.family:    Fonts.primary
                                font.pixelSize: Fonts.lg
                                font.weight:    Fonts.weightBold
                                color: Colors.accentCyan
                            }
                        }

                        Column {
                            spacing: 2
                            Text {
                                text: "KEY"
                                font.pixelSize: Fonts.xs
                                color: Colors.textDisabled
                            }
                            Text {
                                text: root.trackData.key || "—"
                                font.family:    Fonts.primary
                                font.pixelSize: Fonts.lg
                                font.weight:    Fonts.weightBold
                                color: Colors.accentGreen
                            }
                        }
                    }

                    // Volume
                    Row {
                        spacing: Spacing.sm
                        Layout.preferredWidth: 120

                        Text {
                            text: "🔊"
                            font.pixelSize: Fonts.base
                            color: Colors.textSecondary
                            anchors.verticalCenter: parent.verticalCenter
                        }

                        Slider {
                            width: 90
                            from: 0; to: 1
                            value: root.volume
                            onValueChanged: root.volumeChanged(value)
                        }
                    }
                }
            }
        }
    }
}
