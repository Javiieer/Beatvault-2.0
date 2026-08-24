# Third-Party Licenses

BeatVault 2.0 Phase 1 ships without bundled third-party source code.

## Planned Dependencies

| Dependency | Intended Usage | Typical License | Notes |
| --- | --- | --- | --- |
| Qt 6 | UI, application runtime | LGPLv3 / GPLv3 / commercial | Phase 1 requires Core, Gui, Quick |
| SQLite | Embedded database | Public Domain | Planned for later database implementation |
| TagLib | Metadata reading/writing | LGPL-2.1-or-later / MPL-1.1 | Planned abstraction via `IMetadataReader` |
| FFmpeg | Audio decoding backend | LGPL/GPL mix | Must remain behind `IAudioDecoder` |
| Essentia | Audio analysis | AGPLv3 | Must stay isolated behind `IAnalyzer` adapters |
| aubio | Secondary analysis | GPLv3 | Optional complementary analyzer |
| Chromaprint | Fingerprinting | LGPL-2.1-or-later | Planned duplicate detection support |

Review exact license obligations before distributing production builds.
