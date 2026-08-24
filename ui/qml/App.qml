import QtQuick
import QtQuick.Window
import BeatVault

/// BeatVault 2.0 — Main application window.
Window {
    id: appWindow

    title:        "BeatVault 2.0"
    width:        1280
    height:       800
    minimumWidth: 900
    minimumHeight: 600
    visible:      true
    color:        Colors.primaryDark

    // ── Singleton imports (theme) ─────────────────────────────
    // QML Singletons are registered via pragma Singleton in each file.

    // ── C++ Models ───────────────────────────────────────────
    TrackModel {
        id: trackModel
        Component.onCompleted: loadDummyData()
    }

    PlaylistModel {
        id: playlistModel
        Component.onCompleted: loadDummyData()
    }

    // ── State ────────────────────────────────────────────────
    property bool sidebarOpen:  true
    property int  currentPage:  0   // 0=Library, 1=Waveform, 2=Settings, 3=Diagnostics
    property var  currentTrack: ({})
    property bool isPlaying:    false
    property real playPosition: 0.0
    property real volume:       0.8

    // ── Layout ───────────────────────────────────────────────
    Item {
        anchors.fill: parent

        // ── Header ───────────────────────────────────────────
        Header {
            id: appHeader
            anchors { top: parent.top; left: parent.left; right: parent.right }
            sidebarOpen: appWindow.sidebarOpen

            onMenuToggled:     appWindow.sidebarOpen = !appWindow.sidebarOpen
            onSettingsClicked: appWindow.currentPage = 2
            onSearchRequested: (q) => {
                // Future: filter trackModel by query
            }
        }

        // ── Body (Sidebar + Content) ──────────────────────────
        Item {
            anchors {
                top:    appHeader.bottom
                left:   parent.left
                right:  parent.right
                bottom: playerPanel.top
            }

            // Sidebar
            Sidebar {
                id: appSidebar
                anchors { top: parent.top; left: parent.left; bottom: parent.bottom }
                expanded:     appWindow.sidebarOpen
                currentIndex: appWindow.currentPage

                onItemSelected: (idx) => {
                    // Map sidebar nav indices (skipping dividers) to pages
                    const pageMap = {0: 0, 1: 0, 2: 0, 3: 0, 5: 3, 6: 3, 8: 2}
                    if (pageMap[idx] !== undefined)
                        appWindow.currentPage = pageMap[idx]
                }
            }

            // Page content
            Item {
                anchors {
                    top:    parent.top
                    left:   appSidebar.right
                    right:  parent.right
                    bottom: parent.bottom
                }

                // Library page
                LibraryPage {
                    anchors.fill: parent
                    visible:      appWindow.currentPage === 0
                    trackModel:   trackModel

                    onTrackActivated: (data) => {
                        appWindow.currentTrack = data
                        appWindow.currentPage  = 1
                    }
                }

                // Waveform page
                WaveformPage {
                    anchors.fill: parent
                    visible:      appWindow.currentPage === 1
                    trackData:    appWindow.currentTrack
                    isPlaying:    appWindow.isPlaying
                    playPosition: appWindow.playPosition

                    onPlayClicked:  appWindow.isPlaying = true
                    onPauseClicked: appWindow.isPlaying = false
                    onSeeked:       (pos) => appWindow.playPosition = pos
                }

                // Settings page
                SettingsPage {
                    anchors.fill: parent
                    visible:      appWindow.currentPage === 2
                }

                // Diagnostics page
                DiagnosticsPage {
                    anchors.fill: parent
                    visible:      appWindow.currentPage === 3
                }
            }
        }

        // ── Now-Playing Panel ─────────────────────────────────
        NowPlayingPanel {
            id: playerPanel
            anchors { left: parent.left; right: parent.right; bottom: parent.bottom }
            trackData:    appWindow.currentTrack
            isPlaying:    appWindow.isPlaying
            playPosition: appWindow.playPosition
            volume:       appWindow.volume

            onPlayClicked:   appWindow.isPlaying = true
            onPauseClicked:  appWindow.isPlaying = false
            onSeeked:        (pos) => appWindow.playPosition = pos
            onVolumeChanged: (v)   => appWindow.volume = v

            onPrevClicked: {
                // Future: load previous track
            }
            onNextClicked: {
                // Future: load next track
            }
        }
    }

    // ── Playhead animation ────────────────────────────────────
    Timer {
        id: playTimer
        interval: 100
        running:  appWindow.isPlaying
        repeat:   true
        onTriggered: {
            const dur = appWindow.currentTrack.duration || 240
            appWindow.playPosition = Math.min(1.0, appWindow.playPosition + 0.1 / dur)
            if (appWindow.playPosition >= 1.0) {
                appWindow.isPlaying    = false
                appWindow.playPosition = 0.0
            }
        }
    }

    // ── Global keyboard shortcuts ─────────────────────────────
    Item {
        anchors.fill: parent
        focus: true

        Keys.onPressed: (event) => {
            // Space: play/pause
            if (event.key === Qt.Key_Space) {
                appWindow.isPlaying = !appWindow.isPlaying
                event.accepted = true
            }
            // Ctrl+F: focus search (header handles)
            // Ctrl+1-4: page navigation
            if (event.modifiers & Qt.ControlModifier) {
                if      (event.key === Qt.Key_1) { appWindow.currentPage = 0; event.accepted = true }
                else if (event.key === Qt.Key_2) { appWindow.currentPage = 1; event.accepted = true }
                else if (event.key === Qt.Key_3) { appWindow.currentPage = 2; event.accepted = true }
                else if (event.key === Qt.Key_4) { appWindow.currentPage = 3; event.accepted = true }
            }
        }
    }
}
