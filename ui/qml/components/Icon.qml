import QtQuick

/// SVG / text icon wrapper.
Item {
    id: root

    property string source:  ""   // path to SVG file
    property string glyph:   ""   // Unicode glyph (emoji / icon font)
    property int    size:    16
    property color  color:   Colors.textSecondary

    implicitWidth:  size
    implicitHeight: size

    // Glyph path
    Text {
        visible: root.glyph.length > 0 && root.source.length === 0
        anchors.centerIn: parent
        text:  root.glyph
        font.pixelSize: root.size
        color: root.color
    }

    // SVG path (via Image colorization)
    Image {
        visible: root.source.length > 0
        source:  root.source
        width:   root.size
        height:  root.size
        anchors.centerIn: parent
        fillMode: Image.PreserveAspectFit
        layer.enabled: true
        layer.effect: null  // colorize if ShaderEffect available
    }
}
