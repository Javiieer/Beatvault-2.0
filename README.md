# BeatVault 2.0

BeatVault 2.0 is the Phase 1 foundation for a modular DJ music library and audio analysis desktop application built with C++20, CMake, and Qt 6/QML.

## Requirements

- CMake 3.24+
- C++20 compiler (MSVC, Clang, or GCC)
- Qt 6.5+ with Core, Gui, and Quick
- Ninja or another CMake-compatible generator

## Project Layout

- `apps/beatvault/` — desktop entry point
- `src/` — modular backend interfaces and core services
- `ui/` — QML files and UI models
- `tests/` — lightweight CTest-based regression coverage
- `third_party/` — reserved for future dependencies

## Configure and Build

### Linux

```bash
cmake --preset debug
cmake --build --preset build-debug
ctest --preset test-debug
```

### macOS

```bash
cmake --preset relwithdebinfo
cmake --build --preset build-relwithdebinfo
ctest --test-dir out/build/relwithdebinfo
```

### Windows (Developer PowerShell)

```powershell
cmake --preset release
cmake --build --preset build-release
ctest --test-dir out/build/release --output-on-failure
```

## Notes

- The Qt/QML application writes `beatvault.log` with timestamped entries in the working directory.
- If Qt 6.5+ is unavailable, you can still configure backend-only validation locally with `-DBEATVAULT_BUILD_APP=OFF`.
- `THIRD_PARTY_LICENSES.md` tracks planned dependency licensing considerations.
