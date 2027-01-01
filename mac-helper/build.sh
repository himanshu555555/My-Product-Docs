#!/bin/bash
# Glide v3.0.0 (build 57) GENERIC INPUT: AX slider + hold-drag, NX_SYSDEFINED media keys, high-res ROI, mic meter one box, paste-atomic typing silent retry.
set -e
cd "$(dirname "$0")"
APP="Glide.app"
rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
cp glide-logo.svg glide-logo.png "$APP/Contents/Resources/" 2>/dev/null || true
# Glide v3.0.0 (build 57) SIDEBAR ALWAYS DISCOVERABLE 148x44 GLIDE pill proximity hover click-expand Control+Option+G auto-collapse after idle never invisible. On v2.9.7 (build 55) RECORDING DECOUPLED 30FPS dedicated ScreenCaptureKit stream own queue, sendFrame never feeds recording, 60Hz duplicate timer, QA fps gate. On v2.9.6 (build 54) FINAL tiny sidebar pill hover-expand auto-collapse, button font colours ON green OFF white recording red, instantaneous always-on captions separate bottom area, cursor pointer always visible during actions, camera default 320x180 bottom-right. On v2.9.5 (build 53) ONE UNIFIED BOX + BAR-DODGE HOLD + RESIZABLE CAMERA: camera+mic+recording in one camera box, red glow+dot when recording, no separate meter/REC boxes, voice remote pullUpCamera/pullUpMic/startScreenRecording, Aria auto-clicks Allow, off-by-default kept. glide state bar+cursor in every frame/ack, dodge holds until click verified (15s cap, never returns into top-zone cursor), camera PiP drag-corner resize + S/M/L/Full demo presets remembered, packaging QA asserts zip execute bits. On v2.9.4 (build 52) CAMERA+MICROPHONE: OFF by default never auto-start, explicit CAM/MIC/VOICE bar+menu toggles, permission layman caption+Settings deep link, visible indicators, draggable hideable PiP preview, mic level meter, recording PiP composite+mic AAC track, voice-note m4a + transcript sidecar hook (on-device Speech only if already authorised), snapshot only while CAM on. On v2.9.3 (build 51) LATENCY: WS frames/acks after worker hello, adaptive pixels by RTT, diff-skip+ROI, windows inventory, named-only close. On v2.9.2 (build 50): ONE batched build, 1 Jan 2027 evening learnings -- bar/REC pill auto-dodge away from top-of-window work, synthetic clicks never hit Glide END (glide-dodge-blocked), window controls shortcut/AX first with Finder Cmd+W verified close, multiple-window guard reusing the single work and talking windows, splitScreen Aria right 25 percent and work left 75 percent verified in ack, call-visible-first. On v2.9.1 (build 49): controlled screen recording (1 Jan 2027 12:58 IST: like a button, not every session; OFF by default, never auto-starts, floating REC pill button + menu-bar Start/Stop + Control+Option+R + remote recordStart). On v2.9.0 (build 48): native screen recording into H.264 MP4 in Movies/Glide Recordings, Pause pauses recording, END/STOP/quit finalise first, REC indicator never covers the talking window, chunked Cloudflare R2 upload queue via worker (deploy and bucket need Himanshu approval, local save and queue until then). On v2.8.3 (build 47): talking-window auto-adjust, small side window on the non-work side before work, moves again when the work area changes, never interferes. On v2.8.2 (build 46): talking-window strict no, work never reuses, navigates, covers or closes the talking window at any size, new work opens in a genuinely new separate window with Cmd+N first, verify both windows visible. On v2.8.1 (build 45): compile fix, invalid escape removed from shortcut-token allowed set, QA scans all Swift string literals for invalid escapes. On v2.8 (build 44): complete proper English caption sentences only, full wording, multi-line wrap with no truncation, caption fits whole sentence until next sentence. On v2.7 (build 43): call volume optimal/low on calls, Aria voice above video, mute only named video, M/K/Up/Down volume shortcuts; Mac shortcuts toggle skill Cmd+Tab/Cmd+backtick/Ctrl+Tab/hide/minimize/Spotlight/Mission Control/spaces. On v2.6 (build 42): instant window/tab switch -- AX raise by title frontmost/Chrome/Muse first exact early exit, no menu hunting; shortcut-first close Cmd+Shift+W/Cmd+W/Cmd+Q; Cmd+backtick/Ctrl+Tab cycle; key leak fix unknown shortcut tokens never typed literally. On v2.5 (build 41): universal learnings any app -- shortcuts first, dialog exact centre, re-locate missed click, Window-menu reuse, talking window Muse app or Chrome auto-corner, asset-first, human-perspective views, moderate verify. On v2.4.1 (build 40) compile fix. On v2.4 (build 39): fastest -- async paste-restore, trimmed waits/click/frame, captions off action path, batch one-mark. On v2.3 (build 38): 31 Dec learnings -- clear-first editor paste, reuse-existing-tab, zoom 10% helper, Blender interior camera, proof-before-done. v2.2: paste-burst code typing, instant click, takeover-abort, END button, logo v2: auto call-window separate/park/protect + implicit auto-corner,
# auto takeover (button backup), kill switch, focus guard, adaptive speed, emerald/gold branding.
# v1.32: call window protected -- browsing/actions target main Chrome window, never small Muse window.
# v1.30: static PiP/avatar removed (Himanshu 31 Dec 15:24 IST) -- no bundled avatar.
cat > "$APP/Contents/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleName</key><string>Glide</string>
<key>CFBundleDisplayName</key><string>Glide</string>
<key>CFBundleIdentifier</key><string>com.scrollstopper.aria-overlay</string>
<key>CFBundleExecutable</key><string>Glide</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleShortVersionString</key><string>3.0.2</string>
<key>CFBundleVersion</key><string>60</string>
<key>CFBundleIconFile</key><string>Glide</string>
<key>LSMinimumSystemVersion</key><string>11.0</string>
<key>LSUIElement</key><true/>
<key>NSCameraUsageDescription</key><string>Glide uses the camera only when you press CAM to turn it on, for the preview, snapshots and recording picture-in-picture.</string>
<key>NSSpeechRecognitionUsageDescription</key><string>Glide transcribes voice notes on this Mac only, and only if Speech Recognition is already allowed for Glide. It never asks on its own.</string>
<key>NSMicrophoneUsageDescription</key><string>Glide uses the microphone only when you press MIC or VOICE, for the level meter, voice notes and recording sound.</string>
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
  common="-O -target ${arch}-apple-macos11.0 -framework Cocoa -framework CoreGraphics -framework ApplicationServices -framework CoreMedia -framework CoreVideo -framework CoreImage -framework AVFoundation -framework CryptoKit -framework Speech"
  # shellcheck disable=SC2086
  if swiftc $common -Xlinker -weak_framework -Xlinker ScreenCaptureKit main.swift -o "$out" 2>/tmp/aria-build-${arch}.log; then
    echo "Built $arch with ScreenCaptureKit (weak-linked)"
  else
    echo "ScreenCaptureKit unavailable in this SDK for $arch; building with CG capture fallback (no CLT update needed)"
    cat /tmp/aria-build-${arch}.log
    # shellcheck disable=SC2086
    swiftc $common main.swift -o "$out" 2>/tmp/aria-build2.log || { grep -m 5 "error:" /tmp/aria-build2.log | while IFS= read -r l; do echo "::error::$l"; done; exit 1; }
  fi
}
# Build ONLY the host architecture. macOS 27.3 CLT ships arm64-only
# swiftCompatibility libs, so x86_64 link fails on Apple Silicon and
# must never fail the whole install. Universal is not needed: the app
# is built on the Mac it runs on.
HOST_ARCH="$(uname -m)"
case "$HOST_ARCH" in
  arm64|x86_64) ;;
  *) echo "Unknown host arch: $HOST_ARCH"; exit 1 ;;
esac
echo "Host arch: $HOST_ARCH -- building $HOST_ARCH only"
build_arch "$HOST_ARCH" "/tmp/AriaOverlay-$HOST_ARCH"
cp "/tmp/AriaOverlay-$HOST_ARCH" "$APP/Contents/MacOS/Glide"
chmod +x "$APP/Contents/MacOS/Glide"
# Glide app icon: emerald orb + gold wing (glide-logo.png -> .icns)
if [ -f glide-logo.png ] && command -v iconutil >/dev/null && command -v sips >/dev/null; then
  rm -rf /tmp/Glide.iconset; mkdir -p /tmp/Glide.iconset
  for sz in 16 32 128 256 512; do sips -z $sz $sz glide-logo.png --out /tmp/Glide.iconset/icon_${sz}x${sz}.png >/dev/null; d=$((sz*2)); sips -z $d $d glide-logo.png --out /tmp/Glide.iconset/icon_${sz}x${sz}@2x.png >/dev/null; done
  iconutil -c icns /tmp/Glide.iconset -o "$APP/Contents/Resources/Glide.icns" && echo "Glide icon installed"
fi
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
  # Plain ad-hoc: the standard, known-working signature for TCC
  # registration (Recently Requested on macOS 27.3 / Accessibility list
  # before). The v1.7 identifier-pinned designated requirement was
  # untested on a real Mac -- removed as a suspect variable. Grants may
  # need re-allow after an update; that is expected, not a failure.
  codesign --force --deep --sign - "$APP"
  echo "Signed ad-hoc (no stable identity found)"
fi
echo "Built $HOST_ARCH, macOS 11+: $APP"

# CI workflow expects legacy name
cp -R Glide.app "Aria Overlay.app" && cp Glide.app/Contents/MacOS/Glide "Aria Overlay.app/Contents/MacOS/AriaOverlay"
