#!/bin/bash
# ForgeCut CI compile+selftest proof (branch forgecut-ci only).
# Workflow aria-overlay.yml expects "Aria Overlay.app" after build;
# we build ForgeCut.app, mirror it under that name for the workflow's
# file/codesign steps, then run the synthetic render selftest.
set -e
cd "$(dirname "$0")"
APP="ForgeCut.app"
rm -rf "$APP" "Aria Overlay.app"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
cat > "$APP/Contents/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleName</key><string>ForgeCut</string>
<key>CFBundleIdentifier</key><string>com.forgeadda.forgecut</string>
<key>CFBundleExecutable</key><string>ForgeCut</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleShortVersionString</key><string>1.0.0</string>
<key>CFBundleVersion</key><string>1</string>
<key>LSMinimumSystemVersion</key><string>12.0</string>
<key>NSSpeechRecognitionUsageDescription</key><string>ForgeCut transcribes recordings on this Mac only.</string>
</dict></plist>
PLIST
HOST_ARCH="$(uname -m)"
swiftc -O -target "${HOST_ARCH}-apple-macos12.0" \
  -framework Cocoa -framework AVFoundation -framework CoreImage \
  -framework CryptoKit -framework Speech \
  main.swift -o "$APP/Contents/MacOS/ForgeCut"
chmod +x "$APP/Contents/MacOS/ForgeCut"
codesign --force --deep --sign - "$APP"
cp -R "$APP" "Aria Overlay.app"
cp "$APP/Contents/MacOS/ForgeCut" "Aria Overlay.app/Contents/MacOS/AriaOverlay"
chmod +x "Aria Overlay.app/Contents/MacOS/AriaOverlay"
echo "ForgeCut compiled $HOST_ARCH; running selftest"
"./$APP/Contents/MacOS/ForgeCut" --selftest
