#!/usr/bin/env bash
# Builds build/dinky.app and signs it with a stable identity, so the Accessibility grant survives rebuilds.
# Usage: scripts/bundle.sh [--debug]
set -euo pipefail
cd "$(dirname "$0")/.."

VERSION="${VERSION:-0.0}"
BUILD="${BUILD:-1}"
IDENTITY="${IDENTITY:-Apple Development: Mikkel Malmberg (VAW8MWER4W)}"
CONFIG=release
[[ "${1:-}" == "--debug" ]] && CONFIG=debug

BUILD_FLAGS=(-c "$CONFIG" --jobs 4)
if [[ "$CONFIG" == release ]]; then
  BUILD_FLAGS+=(--arch arm64 --arch x86_64)
fi
swift build "${BUILD_FLAGS[@]}"

APP=build/dinky.app
rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS"
cp "$(swift build "${BUILD_FLAGS[@]}" --show-bin-path)/dinky" "$APP/Contents/MacOS/dinky"
cp Resources/Info.plist "$APP/Contents/Info.plist"
plutil -replace CFBundleShortVersionString -string "$VERSION" "$APP/Contents/Info.plist"
plutil -replace CFBundleVersion -string "$BUILD" "$APP/Contents/Info.plist"

# The app icon: Resources/Dinky.icon (Icon Composer) compiled into Assets.car and an icns fallback.
ICON_OUT="$(mktemp -d)"
xcrun actool "$PWD/Resources/Dinky.icon" --compile "$ICON_OUT" --platform macosx --minimum-deployment-target 15.0 \
  --app-icon Dinky --include-all-app-icons --output-partial-info-plist "$ICON_OUT/partial.plist" >/dev/null
mkdir -p "$APP/Contents/Resources"
cp "$ICON_OUT/Assets.car" "$ICON_OUT/Dinky.icns" "$APP/Contents/Resources/"
plutil -replace CFBundleIconFile -string Dinky "$APP/Contents/Info.plist"
plutil -replace CFBundleIconName -string Dinky "$APP/Contents/Info.plist"
rm -rf "$ICON_OUT"

codesign --force --sign "$IDENTITY" "$APP"
echo "built $APP ($CONFIG, $VERSION build $BUILD)"
