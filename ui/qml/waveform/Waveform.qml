import QtQuick

/// Canvas-based waveform placeholder with beat grid and playhead.
Item {
    id: root

    property real   playPosition: 0.0   // 0..1
    property real   bpm:          128.0
    property real   durationSecs: 240.0
    property color  waveColor:    Colors.waveform
    property color  bgColor:      Colors.primaryDark

    signal seeked(real position)

    Rectangle {
        anchors.fill: parent
        color: root.bgColor
    }

    // ── Main waveform canvas ──────────────────────────────────
    Canvas {
        id: waveCanvas
        anchors.fill: parent

        onPaint: {
            const ctx = getContext("2d")
            ctx.clearRect(0, 0, width, height)

            // Background gradient
            const grad = ctx.createLinearGradient(0, 0, 0, height)
            grad.addColorStop(0,   Qt.rgba(0.07, 0.08, 0.22, 1).toString())
            grad.addColorStop(0.5, Qt.rgba(0.10, 0.12, 0.32, 1).toString())
            grad.addColorStop(1,   Qt.rgba(0.07, 0.08, 0.22, 1).toString())
            ctx.fillStyle = grad
            ctx.fillRect(0, 0, width, height)

            const cy   = height / 2
            const cols = Math.floor(width / 3)

            // Pseudo-random waveform using seeded noise
            const seed = 42
            function pseudo(i) {
                let x = Math.sin(i * 9301 + seed * 49297) * 233280
                return x - Math.floor(x)
            }

            // Draw mirrored waveform bars
            for (let i = 0; i < cols; i++) {
                const x       = i * 3
                const normalized = pseudo(i)
                const h       = normalized * cy * 0.8 + cy * 0.1
                const alpha   = 0.5 + normalized * 0.5
                const played  = x / width < root.playPosition

                ctx.fillStyle = played
                    ? Qt.rgba(0, 0.85, 1.0, alpha).toString()       // cyan for played portion
                    : Qt.rgba(0.31, 0.27, 0.90, alpha).toString()   // indigo for unplayed

                ctx.fillRect(x, cy - h, 2, h * 2)
            }

            // Mid-line
            ctx.strokeStyle = Qt.rgba(1, 1, 1, 0.06).toString()
            ctx.lineWidth   = 1
            ctx.beginPath()
            ctx.moveTo(0, cy)
            ctx.lineTo(width, cy)
            ctx.stroke()
        }

        // Redraw when position changes
        onWidthChanged:  requestPaint()
        onHeightChanged: requestPaint()
    }

    // ── Beat grid overlay ─────────────────────────────────────
    BeatGridOverlay {
        anchors.fill: parent
        bpm:          root.bpm
        durationSecs: root.durationSecs
        playPosition: root.playPosition
    }

    // Re-paint when position changes (for played/unplayed tint)
    onPlayPositionChanged: waveCanvas.requestPaint()

    // ── Playhead ──────────────────────────────────────────────
    Rectangle {
        x:     root.playPosition * parent.width - 1
        y:     0
        width: 2
        height: parent.height
        color: Colors.playhead
        z:     10

        // Glow effect
        Rectangle {
            anchors.centerIn: parent
            width:  6
            height: parent.height
            color: Qt.rgba(Colors.playhead.r, Colors.playhead.g, Colors.playhead.b, 0.2)
        }
    }

    // ── Seek interaction ──────────────────────────────────────
    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.CrossCursor
        onClicked:   (mouse) => root.seeked(mouse.x / root.width)
        onPositionChanged: (mouse) => {
            if (mouse.buttons & Qt.LeftButton)
                root.seeked(mouse.x / root.width)
        }
    }
}
