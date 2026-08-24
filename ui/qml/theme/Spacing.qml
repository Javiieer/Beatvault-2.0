pragma Singleton
import QtQuick

QtObject {
    // 8px base unit
    readonly property int base: 8

    readonly property int xs:   4   // base * 0.5
    readonly property int sm:   8   // base * 1
    readonly property int md:   12  // base * 1.5
    readonly property int lg:   16  // base * 2
    readonly property int xl:   24  // base * 3
    readonly property int xxl:  32  // base * 4
    readonly property int xxxl: 48  // base * 6
    readonly property int huge: 64  // base * 8

    // ── Component-specific ───────────────────────────────────
    readonly property int buttonPaddingH: 16
    readonly property int buttonPaddingV: 8
    readonly property int inputPaddingH:  12
    readonly property int inputPaddingV:  8
    readonly property int cardPadding:    16
    readonly property int sectionGap:     24

    // ── Radii ────────────────────────────────────────────────
    readonly property int radiusXs: 3
    readonly property int radiusSm: 6
    readonly property int radiusMd: 8
    readonly property int radiusLg: 12
    readonly property int radiusFull: 9999
}
