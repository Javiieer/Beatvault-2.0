import QtQuick

/// Rotating loading indicator.
Item {
    id: root

    property int   size:  32
    property color color: Colors.accentCyan
    property int   speed: 700   // ms per full rotation

    width:  size
    height: size

    Rectangle {
        anchors.centerIn: parent
        width:  root.size
        height: root.size
        radius: root.size / 2
        color: "transparent"
        border.width: Math.max(2, root.size * 0.1)
        border.color: Qt.rgba(
            root.color.r,
            root.color.g,
            root.color.b,
            0.2
        )
    }

    Rectangle {
        id: arc
        anchors.centerIn: parent
        width:  root.size
        height: root.size
        radius: root.size / 2
        color: "transparent"
        border.width: Math.max(2, root.size * 0.1)
        border.color: root.color

        // Clip to roughly a quarter arc using a gradient-like mask trick
        layer.enabled: true
        layer.effect: null // We rely on RotationAnimator for the visual effect

        RotationAnimator on rotation {
            from: 0; to: 360
            duration: root.speed
            loops: Animation.Infinite
        }
    }
}
