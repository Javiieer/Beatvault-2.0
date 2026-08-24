import QtQuick
import QtQuick.Layouts

/// Diagnostics / analysis status page.
Item {
    id: root

    Column {
        anchors {
            fill:    parent
            margins: Spacing.xl
        }
        spacing: Spacing.lg

        Text {
            text: "Analysis Diagnostics"
            font.family:    Fonts.primary
            font.pixelSize: Fonts.xl
            font.weight:    Fonts.weightSemibold
            color: Colors.textPrimary
        }

        // Summary stats
        Row {
            spacing: Spacing.lg

            Repeater {
                model: [
                    { label: "Total",    value: "247",  color: Colors.textPrimary  },
                    { label: "Analyzed", value: "189",  color: Colors.accentGreen  },
                    { label: "Pending",  value: "42",   color: Colors.accentYellow },
                    { label: "Errors",   value: "16",   color: Colors.accentRed    }
                ]

                Card {
                    width:  110
                    height: 80
                    padding: Spacing.md

                    Column {
                        anchors.centerIn: parent
                        spacing: 4

                        Text {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: modelData.value
                            font.family:    Fonts.primary
                            font.pixelSize: Fonts.hero
                            font.weight:    Fonts.weightBold
                            color: modelData.color
                        }
                        Text {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: modelData.label
                            font.family:    Fonts.primary
                            font.pixelSize: Fonts.sm
                            color: Colors.textSecondary
                        }
                    }
                }
            }
        }

        // Overall progress
        Column {
            width: parent.width
            spacing: Spacing.sm

            Row {
                spacing: Spacing.sm
                Text {
                    text: "Overall progress"
                    font.family:    Fonts.primary
                    font.pixelSize: Fonts.base
                    color: Colors.textPrimary
                }
                Text {
                    text: "76%"
                    font.family:    Fonts.primary
                    font.pixelSize: Fonts.base
                    font.weight:    Fonts.weightSemibold
                    color: Colors.accentCyan
                }
            }

            ProgressBar {
                width: parent.width
                height: 8
                value: 0.76
                fillColor: Colors.accentCyan
            }
        }

        Divider { width: parent.width }

        // Queue list
        Text {
            text: "Analysis Queue"
            font.family:    Fonts.primary
            font.pixelSize: Fonts.base
            font.weight:    Fonts.weightSemibold
            color: Colors.textSecondary
        }

        Rectangle {
            width:  parent.width
            height: 200
            color:  Colors.cardBackground
            radius: Spacing.radiusMd
            border.color: Colors.border
            border.width: 1
            clip: true

            ListView {
                anchors.fill: parent
                anchors.margins: 1
                model: 5
                delegate: Item {
                    width: parent.width
                    height: 40

                    Rectangle {
                        anchors.fill: parent
                        color: index % 2 === 0 ? Qt.rgba(1,1,1,0.02) : "transparent"
                    }

                    Rectangle {
                        anchors { left: parent.left; right: parent.right; bottom: parent.bottom }
                        height: 1; color: Colors.divider; opacity: 0.5
                    }

                    RowLayout {
                        anchors {
                            fill:         parent
                            leftMargin:   Spacing.md
                            rightMargin:  Spacing.md
                        }

                        Spinner {
                            size: 16
                            color: Colors.accentCyan
                            visible: index === 0
                        }
                        Badge {
                            visible: index > 0
                            text: index === 1 ? "done" : "queue"
                            variant: index === 1 ? "success" : "default"
                        }

                        Text {
                            Layout.fillWidth: true
                            text: ["Chemical Bros - Block Rockin Beats",
                                   "Underworld - Born Slippy",
                                   "The Prodigy - Firestarter",
                                   "Aphex Twin - Windowlicker",
                                   "Boards of Canada - Music Is Math"][index]
                            font.family:    Fonts.primary
                            font.pixelSize: Fonts.sm
                            color: index === 0 ? Colors.textPrimary : Colors.textSecondary
                            elide: Text.ElideRight
                        }

                        Text {
                            text: index === 0 ? "Analyzing…" : (index === 1 ? "128.0 BPM · 7B" : "Pending")
                            font.family:    Fonts.primary
                            font.pixelSize: Fonts.xs
                            color: index === 0 ? Colors.accentCyan
                                 : index === 1 ? Colors.accentGreen
                                 : Colors.textDisabled
                        }
                    }
                }
            }
        }
    }
}
