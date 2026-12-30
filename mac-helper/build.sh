#!/bin/bash
set -e
cd "$(dirname "$0")"
APP="Aria Overlay.app"
rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS"
cat > "$APP/Contents/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleName</key><string>Aria Overlay</string>
<key>CFBundleDisplayName</key><string>Aria Overlay</string>
<key>CFBundleIdentifier</key><string>com.scrollstopper.aria-overlay</string>
<key>CFBundleExecutable</key><string>AriaOverlay</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleShortVersionString</key><string>1.6</string>
<key>CFBundleVersion</key><string>7</string>
<key>LSMinimumSystemVersion</key><string>11.0</string>
<key>LSUIElement</key><true/>
</dict></plist>
PLIST
# Universal binary, deployment target macOS 11 for both arches.
# NOTE: swiftc itself has no -weak_framework flag (older CLT rejects it with
# "unknown argument '-weak_framework'"). Weak-link via the linker instead:
#   -Xlinker -weak_framework -Xlinker ScreenCaptureKit
# If the installed SDK is too old to know ScreenCaptureKit at all, fall back
# to building without it -- main.swift already guards with
# #if canImport(ScreenCaptureKit) + #available(macOS 12.3, *) and uses the
# CGWindowListCreateImage capture fallback. No CLT install/update needed.
build_arch() {
  arch="$1"; out="$2"
  common="-O -target ${arch}-apple-macos11.0 -framework Cocoa -framework CoreGraphics -framework ApplicationServices -framework CoreMedia -framework CoreVideo -framework CoreImage"
  # shellcheck disable=SC2086
  if swiftc $common -Xlinker -weak_framework -Xlinker ScreenCaptureKit main.swift -o "$out" 2>/tmp/aria-build-${arch}.log; then
    echo "Built $arch with ScreenCaptureKit (weak-linked)"
  else
    echo "ScreenCaptureKit unavailable in this SDK for $arch; building with CG capture fallback (no CLT update needed)"
    cat /tmp/aria-build-${arch}.log
    # shellcheck disable=SC2086
    swiftc $common main.swift -o "$out"
  fi
}
build_arch arm64 /tmp/AriaOverlay-arm64
build_arch x86_64 /tmp/AriaOverlay-x86_64
lipo -create /tmp/AriaOverlay-arm64 /tmp/AriaOverlay-x86_64 -output "$APP/Contents/MacOS/AriaOverlay"
chmod +x "$APP/Contents/MacOS/AriaOverlay"
# TCC grants (Accessibility/Screen Recording) are tied to the code
# signature. Ad-hoc ("-") changes every build, so grants/prompt state can
# reset on reinstall. If a stable self-signed identity exists, use it so
# grants survive updates. Create once (Keychain Access > Certificate
# Assistant > Create a Certificate, name "Aria Overlay Dev", type Code
# Signing) -- optional; ad-hoc still works, grants may just need re-ON.
if security find-identity -v -p codesigning 2>/dev/null | grep -q "Aria Overlay Dev"; then
  codesign --force --deep --sign "Aria Overlay Dev" "$APP"
  echo "Signed with stable identity: Aria Overlay Dev (TCC grants survive updates)"
else
  codesign --force --deep --sign - "$APP"
  echo "Signed ad-hoc (no stable identity found)"
fi
echo "Built universal (arm64+x86_64), macOS 11+: $APP"
