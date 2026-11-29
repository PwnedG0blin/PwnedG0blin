#!/bin/bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
BUILD="${SNAPSHIFT_BUILD_DIR:-$ROOT/.build}"
mkdir -p "$BUILD/cache"
swiftc "$ROOT/scripts/artwork.swift" -module-cache-path "$BUILD/cache" -o "$BUILD/artwork"
"$BUILD/artwork" "$BUILD"
mkdir -p "$BUILD/SnapShift.iconset"
for size in 16 32 128 256 512; do
  sips -z "$size" "$size" "$BUILD/icon-1024.png" --out "$BUILD/SnapShift.iconset/icon_${size}x${size}.png" >/dev/null
  double=$((size * 2))
  sips -z "$double" "$double" "$BUILD/icon-1024.png" --out "$BUILD/SnapShift.iconset/icon_${size}x${size}@2x.png" >/dev/null
done
iconutil -c icns "$BUILD/SnapShift.iconset" -o "$BUILD/SnapShift.icns"

APP="$BUILD/SnapShift.app"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
for arch in arm64 x86_64; do
  swiftc -parse-as-library -O -target "$arch-apple-macos14.0" -module-cache-path "$BUILD/cache" "$ROOT/Sources/Engine.swift" "$ROOT/Sources/Worker.swift" -o "$BUILD/SnapShiftWorker-$arch"
  swiftc -parse-as-library -O -target "$arch-apple-macos14.0" -module-cache-path "$BUILD/cache" "$ROOT/Sources/Language.swift" "$ROOT/Sources/App.swift" -o "$BUILD/SnapShift-$arch"
done
lipo -create "$BUILD/SnapShiftWorker-arm64" "$BUILD/SnapShiftWorker-x86_64" -output "$APP/Contents/Resources/SnapShiftWorker"
lipo -create "$BUILD/SnapShift-arm64" "$BUILD/SnapShift-x86_64" -output "$APP/Contents/MacOS/SnapShift"
osacompile -o "$APP/Contents/Resources/SnapShift-Desktop.scpt" "$ROOT/Resources/FolderAction.applescript"
cp "$ROOT/Resources/Info.plist" "$APP/Contents/Info.plist"
if test -f "$BUILD/SnapShift.icns"; then cp "$BUILD/SnapShift.icns" "$APP/Contents/Resources/"; fi
codesign --force --sign - "$APP/Contents/Resources/SnapShiftWorker"
codesign --force --sign - "$APP"
codesign --verify --deep --strict "$APP"
echo "$APP"
