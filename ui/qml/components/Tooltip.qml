import QtQuick

/// Hover tooltip.
Item {
    id: root

    property string text:    ""
    property Item   target:  null
    property int    delay:   600

    visible: false
    z: Theme.zTooltip

    implicitWidth:  tipText.implicitWidth + 16
    implicitHeight: 26

    Rectangle {
        anchors.fill: parent
        radius: Spacing.radiusSm
        color:  Colors.popover
        border.color: Colors.border
        border.width: 1

        Text {
            id: tipText
            anchors.centerIn: parent
            text:  root.text
            font.family:    Fonts.primary
            font.pixelSize: Fonts.sm
            color: Colors.textPrimary
        }
    }

    Timer {
        id: showTimer
        interval: root.delay
        onTriggered: root.visible = true
    }

    function show() { showTimer.restart() }
    function hide() { showTimer.stop(); root.visible = false }
}
