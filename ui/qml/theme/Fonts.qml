pragma Singleton
import QtQuick

QtObject {
    // ── Font families ────────────────────────────────────────
    readonly property string primary:   "Segoe UI, Inter, SF Pro Display, Roboto, sans-serif"
    readonly property string mono:      "Cascadia Code, Consolas, JetBrains Mono, monospace"

    // ── Sizes (px) ───────────────────────────────────────────
    readonly property int xs:   10
    readonly property int sm:   12
    readonly property int md:   13
    readonly property int base: 14
    readonly property int lg:   16
    readonly property int xl:   20
    readonly property int xxl:  24
    readonly property int hero:  32

    // ── Weights ──────────────────────────────────────────────
    readonly property int weightLight:    300
    readonly property int weightRegular:  400
    readonly property int weightMedium:   500
    readonly property int weightSemibold: 600
    readonly property int weightBold:     700
}
