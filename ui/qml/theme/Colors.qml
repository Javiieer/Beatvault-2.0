pragma Singleton
import QtQuick

QtObject {
    // ── Primary backgrounds ──────────────────────────────────
    readonly property color primaryDark:    "#0a0e27"
    readonly property color primarySurface: "#15192d"
    readonly property color cardBackground: "#1a1f3a"
    readonly property color elevated:       "#1e2440"
    readonly property color popover:        "#222845"

    // ── Borders & dividers ───────────────────────────────────
    readonly property color border:         "#2a3050"
    readonly property color borderLight:    "#3a4160"
    readonly property color divider:        "#1e2440"

    // ── Text ─────────────────────────────────────────────────
    readonly property color textPrimary:    "#e0e0ff"
    readonly property color textSecondary:  "#9099b7"
    readonly property color textDisabled:   "#4a5270"
    readonly property color textInverse:    "#0a0e27"

    // ── Accents ──────────────────────────────────────────────
    readonly property color accentCyan:     "#00d9ff"
    readonly property color accentGreen:    "#00ff88"
    readonly property color accentRed:      "#ff4466"
    readonly property color accentPurple:   "#a855f7"
    readonly property color accentOrange:   "#ff7f50"
    readonly property color accentYellow:   "#ffd700"

    // ── State colors ─────────────────────────────────────────
    readonly property color stateSuccess:   "#00ff88"
    readonly property color stateWarning:   "#ffd700"
    readonly property color stateError:     "#ff4466"
    readonly property color stateInfo:      "#00d9ff"

    // ── Selection & hover ────────────────────────────────────
    readonly property color selectionBg:    "#2a3a5a"
    readonly property color hoverBg:        "#1e2847"
    readonly property color activeBg:       "#1a2d52"

    // ── Waveform ─────────────────────────────────────────────
    readonly property color waveform:       "#4f46e5"
    readonly property color waveformDim:    "#2d2880"
    readonly property color beatGrid:       "#2a3050"
    readonly property color playhead:       "#00d9ff"

    // ── Buttons ──────────────────────────────────────────────
    readonly property color buttonDefault:  "#2a3050"
    readonly property color buttonHover:    "#3a4270"
    readonly property color buttonPressed:  "#1e2540"
    readonly property color buttonPrimary:  "#00d9ff"
    readonly property color buttonDanger:   "#ff4466"

    // ── Overlay ──────────────────────────────────────────────
    readonly property color overlay:        Qt.rgba(0, 0, 0, 0.6)
    readonly property color overlayLight:   Qt.rgba(0, 0, 0, 0.3)

    // ── Sidebar ──────────────────────────────────────────────
    readonly property color sidebarBg:      "#0e1228"
    readonly property color sidebarActive:  "#1a2d52"

    // ── Header ───────────────────────────────────────────────
    readonly property color headerBg:       "#0d1126"
    readonly property color headerBorder:   "#1e2440"
}
