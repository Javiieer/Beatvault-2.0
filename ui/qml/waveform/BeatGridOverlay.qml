import QtQuick

/// Draws beat grid vertical lines over the waveform.
Item {
    id: root

    property real bpm:          128.0
    property real durationSecs: 240.0
    property real playPosition: 0.0

    clip: false

    Canvas {
        anchors.fill: parent

        onPaint: {
            const ctx = getContext("2d")
            ctx.clearRect(0, 0, width, height)

            if (root.bpm <= 0 || root.durationSecs <= 0) return

            const beatSecs    = 60.0 / root.bpm
            const totalBeats  = root.durationSecs / beatSecs
            const pxPerBeat   = width / totalBeats

            // Only draw if beat grid is dense enough to be visible
            if (pxPerBeat < 2) return

            ctx.lineWidth = 1

            for (let beat = 0; beat < totalBeats; beat++) {
                const x       = beat * pxPerBeat
                const isBar   = beat % 4 === 0

                ctx.strokeStyle = isBar
                    ? Qt.rgba(0.16, 0.19, 0.31, 0.8).toString()
                    : Qt.rgba(0.16, 0.19, 0.31, 0.4).toString()

                ctx.beginPath()
                ctx.moveTo(x, 0)
                ctx.lineTo(x, isBar ? height : height * 0.6)
                ctx.stroke()

                // Beat number label on bars
                if (isBar && pxPerBeat * 4 > 20) {
                    ctx.fillStyle = Qt.rgba(0.56, 0.60, 0.72, 0.6).toString()
                    ctx.font      = "9px sans-serif"
                    ctx.fillText(beat / 4 + 1, x + 2, 10)
                }
            }
        }

        onWidthChanged:  requestPaint()
        onHeightChanged: requestPaint()

        Component.onCompleted: requestPaint()
    }
}
