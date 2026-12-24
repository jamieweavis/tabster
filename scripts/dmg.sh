#!/usr/bin/env bash
# Package a signed app as build/Tabster-<version>-macos-<arch>.dmg and print its path.
# Usage: scripts/dmg.sh build/Tabster.app
set -euo pipefail

app="$1"
version="$(/usr/libexec/PlistBuddy -c "Print :CFBundleShortVersionString" "$app/Contents/Info.plist")"
arch="$(lipo -archs "$app/Contents/MacOS/Tabster")"
case "$arch" in *" "*) arch="universal" ;; esac
dmg="build/Tabster-$version-macos-$arch.dmg"

rm -rf build/dmg
mkdir -p build/dmg
ditto "$app" build/dmg/Tabster.app
ln -s /Applications build/dmg/Applications
hdiutil create -volname Tabster -srcfolder build/dmg -format UDZO -ov "$dmg" >&2
echo "$dmg"
