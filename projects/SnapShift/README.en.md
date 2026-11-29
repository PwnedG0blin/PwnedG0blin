# SnapShift 1.0.0 Beta 3

**Public Beta – project page published; downloads pending**

**Keep HDR. Share with ease.**

[Deutsch](README.de.md) · [Release notes](RELEASE-NOTES.md) · [All projects](../../README.md)

SnapShift automatically creates compatible PNG/JPG sharing copies of new HEIC/HEIF files directly on your Mac desktop. Your HDR original remains unchanged.

## System requirements
- macOS 14.0 Sonoma or later; no fixed upper version limit.
- Universal app and image worker for Apple silicon and Intel.
- Tested in use on Apple silicon running macOS 27.3. Intel and earlier supported macOS versions have not yet been tested separately in use.
- No FFmpeg, Homebrew, Python or cloud runtime dependencies.

**Since Beta 2:** German and English can be selected directly in the app. The selection applies immediately and persists; without a saved selection, the app follows the system language for German or English. The main window, About menu and status messages are translated. The About window opens only from the app menu and is not restored at launch.

**New in Beta 3:** Existing Desktop Folder Actions are reused by path; scripts are registered using the HFS path expected by System Events. Repeated activation does not create a duplicate Desktop registration. Disabling removes only SnapShift's script, preserving the shared Folder Action and ClipShift. Permission guidance appears only when automation access is actually denied.

## Features
- A native Folder Action reacts to new individual HEIC/HEIF files directly on the Desktop. No periodic scanning or screen monitoring. Only the newly arrived file is checked for a limited time to ensure writing has finished.
- Local text recognition using Apple Vision, with assessment of color diversity and uniform areas.
- PNG for text, user interfaces, flat colors or uncertain content. JPG at 92% quality for clearly detailed content with no detected text, only if at least 20% smaller than the equivalent PNG. JPG can be disabled.
- Creates a sharing copy next to the original, named `Filename – Teilen.png` or `Filename – Teilen.jpg`. Uses Apple ImageIO to convert to 8-bit-per-channel SDR/sRGB; preserves dimensions and orientation, and omits location metadata.
- Original HEIC/HEIF files are never deleted, moved or modified. Existing outputs are not overwritten. Duplicate events are recognized by local checksums; multiple images are processed sequentially.
- No changes to MOV files or ClipShift's own functionality; existing Desktop Folder Actions are shared.

Format selection is a conservative heuristic, not guaranteed content recognition. The sharing copy is not an HDR archival copy.

## Installation
1. Open the DMG and drag SnapShift.app into Applications.
2. Open SnapShift and choose “Für Desktop aktivieren” (Enable for Desktop).
3. If prompted, allow System Events automation and Desktop access. Full Disk Access and Screen Recording permission are not required.
4. Save a new HEIC/HEIF image directly on the Desktop.

Existing Desktop images are not processed in bulk. Once enabled, the app can be closed. “Deaktivieren” (Disable) removes only SnapShift's script from the shared Desktop Folder Action; other scripts are preserved.

This beta is locally ad-hoc signed, not Developer ID signed or Apple notarized. There is no need to disable global security settings.

## Privacy and limitations
No uploads, telemetry, external AI services or storage of recognized text. The worker, settings, lock files and local processing receipts (filenames, checksums and format choices) are stored under `~/Library/Application Support/SnapShift/`. Errors may be recorded in `last-error.json`. “Ordner öffnen” (Open folder) opens this location. The compiled Folder Action is stored at `~/Library/Scripts/Folder Action Scripts/SnapShift – HEIC auf Desktop.scpt`.

Does not process videos, Live Photos, animated HEIF sequences, RAW files or subfolders. Limits: 256 MiB input, 16,000 pixels per side, 40 megapixels. Retain the original for complete HDR and capture metadata.

## Build and release
The source package uses Xcode/Command Line Tools and the macOS SDK. `./scripts/build.sh` builds both architectures targeting macOS 14.0. DMG packaging additionally uses Python with ds-store 1.3.1 and mac-alias 2.2.2 as build tools only; see the source package.

File: `SnapShift-1.0.0-beta.3-Mac.dmg` · Planned tag: `snapshift-v1.0.0-beta.3`.

[Releases](https://github.com/PwnedG0blin/PwnedG0blin/releases) — the completed beta is documented; the DMG and source package are pending publication as release assets.

## Support and license
[Report an issue](https://github.com/PwnedG0blin/PwnedG0blin/issues) · [Support](https://pwnedg0blin.pages.dev/support). Remove private filenames and diagnostics before sharing.

MIT · Free · © 2026 PwnedG0blin.

Developed by [PwnedG0blin](https://github.com/PwnedG0blin)  
Local · Free · No periodic polling
