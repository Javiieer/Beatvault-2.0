# BeatVault 2.0

Professional DJ Music Library & Audio Analysis Platform

## Phase 2A — Professional UI & Theme System

### Building

**Requirements:**
- CMake 3.21+
- Qt 6.5+ (Core, Gui, Quick, QuickControls2)
- Ninja (recommended) or Make
- C++20 capable compiler

```bash
cmake --preset=debug
cmake --build --preset=debug
./out/build/debug/apps/beatvault/beatvault
```

### Keyboard Shortcuts

| Key | Action |
|---|---|
| `Space` | Play / Pause |
| `Ctrl+1-4` | Page navigation |
| `Ctrl+A` | Select all tracks |
| `Ctrl+F` | Focus search |
| `Delete` | Remove selected tracks |
| `Escape` | Clear selection |

### Color Palette

| Token | Value | Usage |
|---|---|---|
| `primaryDark` | `#0a0e27` | Window background |
| `accentCyan` | `#00d9ff` | Active, BPM, interactive |
| `accentGreen` | `#00ff88` | Success, analyzed |
| `accentRed` | `#ff4466` | Errors, danger |
| `waveform` | `#4f46e5` | Waveform bars |
