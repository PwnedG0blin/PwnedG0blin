#!/bin/bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
BUILD="${SNAPSHIFT_BUILD_DIR:-$ROOT/.build}"
PYTHON="${SNAPSHIFT_PACKAGING_PYTHON:-python3}"
DIST="${SNAPSHIFT_DIST_DIR:-$ROOT/dist}"
mkdir -p "$DIST"
swiftc "$ROOT/scripts/dmg-background.swift" -module-cache-path "$BUILD/cache" -o "$BUILD/dmg-background"
"$BUILD/dmg-background" "$BUILD/background.png"
WORK="$(mktemp -d "$BUILD/dmg.XXXXXX")"
MOUNT="$(mktemp -d "${TMPDIR:-/tmp}/snapshift-mount.XXXXXX")"
cleanup() { hdiutil detach "$MOUNT" -quiet 2>/dev/null || true; rm -rf "$WORK"; rmdir "$MOUNT" 2>/dev/null || true; }
trap cleanup EXIT
mkdir -p "$WORK/stage/.background" "$MOUNT"
ditto "$BUILD/SnapShift.app" "$WORK/stage/SnapShift.app"
ln -s /Applications "$WORK/stage/Applications"
cp "$BUILD/background.png" "$WORK/stage/.background/background.png"
cp "$ROOT/LICENSE" "$WORK/stage/.background/LICENSE"
hdiutil create -volname SnapShift -fs HFS+ -size 96m -srcfolder "$WORK/stage" -format UDRW "$WORK/layout.dmg" -quiet
if diskutil image attach --help >/dev/null 2>&1; then
  diskutil image attach --mountPoint "$MOUNT" --nobrowse "$WORK/layout.dmg"
else
  hdiutil attach "$WORK/layout.dmg" -mountpoint "$MOUNT" -readwrite -nobrowse
fi
clang -Wno-deprecated-declarations -framework Foundation -framework CoreServices "$ROOT/scripts/make-alias.m" -o "$BUILD/make-alias"
SNAPSHIFT_ALIAS_TOOL="$BUILD/make-alias" "$PYTHON" "$ROOT/scripts/dmg-layout.py" "$MOUNT"
sync
hdiutil detach "$MOUNT" -quiet
hdiutil convert "$WORK/layout.dmg" -format UDZO -ov -o "$DIST/SnapShift-1.0.0-beta.3-Mac.dmg" -quiet
hdiutil verify "$DIST/SnapShift-1.0.0-beta.3-Mac.dmg"
shasum -a 256 "$DIST/SnapShift-1.0.0-beta.3-Mac.dmg" > "$DIST/SHA256SUMS.txt"
