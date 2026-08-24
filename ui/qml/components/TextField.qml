import QtQuick
import QtQuick.Controls.Basic as Controls

/// BeatVault styled text input.
Controls.TextField {
    id: root

    property string placeholder: ""
    property bool   hasError:    false
    property string errorText:   ""
    property string prefixIcon:  ""

    implicitHeight: 36
    implicitWidth:  200

    leftPadding:  prefixIcon.length > 0 ? 36 : Spacing.inputPaddingH
    rightPadding: Spacing.inputPaddingH

    font.family:    Fonts.primary
    font.pixelSize: Fonts.base
    color: Colors.textPrimary
    placeholderText: root.placeholder
    placeholderTextColor: Colors.textDisabled

    selectionColor:      Qt.rgba(0, 0.85, 1.0, 0.35)
    selectedTextColor:   Colors.textPrimary

    background: Rectangle {
        radius: Spacing.radiusSm
        color:  Colors.primarySurface
        border.color: {
            if (root.hasError) return Colors.stateError
            if (root.activeFocus) return Colors.accentCyan
            return Colors.border
        }
        border.width: root.activeFocus ? 1.5 : 1
        Behavior on border.color { ColorAnimation { duration: Theme.durationFast } }
    }

    // Prefix icon
    Text {
        visible: root.prefixIcon.length > 0
        text:    root.prefixIcon
        anchors {
            left: parent.left
            leftMargin: Spacing.sm
            verticalCenter: parent.verticalCenter
        }
        font.pixelSize: Fonts.md
        color: root.activeFocus ? Colors.accentCyan : Colors.textSecondary
        Behavior on color { ColorAnimation { duration: Theme.durationFast } }
    }

    // Error label
    Text {
        visible: root.hasError && root.errorText.length > 0
        text:    root.errorText
        anchors {
            top: parent.bottom
            topMargin: 2
            left: parent.left
        }
        font.family:    Fonts.primary
        font.pixelSize: Fonts.xs
        color: Colors.stateError
    }
}
