pragma Singleton
import QtQuick

QtObject {
    // Convenience aliases
    readonly property var colors:  Colors
    readonly property var fonts:   Fonts
    readonly property var spacing: Spacing

    // ── Z-index layers ───────────────────────────────────────
    readonly property int zBase:    0
    readonly property int zOverlay: 100
    readonly property int zDialog:  200
    readonly property int zTooltip: 300
    readonly property int zNotify:  400

    // ── Animation durations (ms) ─────────────────────────────
    readonly property int durationFast:   120
    readonly property int durationNormal: 200
    readonly property int durationSlow:   350

    // ── Easing ───────────────────────────────────────────────
    readonly property int easingStandard: Easing.OutCubic
    readonly property int easingDecelerate: Easing.OutQuart
    readonly property int easingAccelerate: Easing.InCubic

    // ── Layout constants ─────────────────────────────────────
    readonly property int sidebarWidth:         220
    readonly property int sidebarCollapsed:     52
    readonly property int headerHeight:         56
    readonly property int playerHeight:         140
    readonly property int tableRowHeight:       36
    readonly property int tableHeaderHeight:    38
    readonly property int contextMenuItemHeight: 32
}
