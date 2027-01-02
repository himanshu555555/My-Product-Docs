#!/bin/bash
# ForgeCut v1.2.0 (build 6) — ForgeAdda Mac video editor, native AVFoundation.
set -e
cd "$(dirname "$0")"
APP="ForgeCut.app"
rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
cat > "$APP/Contents/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleName</key><string>ForgeCut</string>
<key>CFBundleDisplayName</key><string>ForgeCut</string>
<key>CFBundleIdentifier</key><string>com.forgeadda.forgecut</string>
<key>CFBundleExecutable</key><string>ForgeCut</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleShortVersionString</key><string>1.2.0</string>
<key>CFBundleVersion</key><string>6</string>
<key>LSMinimumSystemVersion</key><string>12.0</string>
<key>NSSpeechRecognitionUsageDescription</key><string>ForgeCut transcribes your recordings on this Mac only, to write transcript sidecars for editing. It never uploads audio.</string>
</dict></plist>
PLIST
HOST_ARCH="$(uname -m)"
case "$HOST_ARCH" in
  arm64|x86_64) ;;
  *) echo "Unknown host arch: $HOST_ARCH"; exit 1 ;;
esac
echo "Host arch: $HOST_ARCH -- building $HOST_ARCH only"
swiftc -O -target "${HOST_ARCH}-apple-macos12.0" \
  -framework Cocoa -framework AVKit -framework QuartzCore -framework AVFoundation -framework CoreImage \
  -framework CryptoKit -framework Speech \
  main.swift -o "$APP/Contents/MacOS/ForgeCut"
chmod +x "$APP/Contents/MacOS/ForgeCut"
if security find-identity -v -p codesigning 2>/dev/null | grep -q "Aria Overlay Dev"; then
  codesign --force --deep --sign "Aria Overlay Dev" "$APP"
  echo "Signed with stable identity: Aria Overlay Dev"
else
  codesign --force --deep --sign - "$APP"
  echo "Signed ad-hoc (no stable identity found)"
fi
echo "Built $HOST_ARCH, macOS 12+: $APP"
