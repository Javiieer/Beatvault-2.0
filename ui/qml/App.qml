import QtQuick
import QtQuick.Window

Window {
    id: root
    width: 1280
    height: 720
    visible: true
    color: "#11161d"
    title: "BeatVault 2.0"

    Rectangle {
        anchors.fill: parent
        color: root.color

        Text {
            anchors.centerIn: parent
            color: "#f3f6fb"
            font.pixelSize: 36
            font.bold: true
            text: "BeatVault 2.0"
        }
    }
}
