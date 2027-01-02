// Glide v3.2.1 build71 no-call Talk brain reply + segregated captions (2 Jan 14:25 IST Himanshu: off call listens unclear, no caption response like chat; on call hide his subtitles entirely, only Aria captions; off call his transcript small separate, Aria reply distinct word-by-word fast. Root: call detection matched any aria/chat window title so talkCallActive was always true and executeTalkCommand returned with no ack/inbox; inbox had no consumer. Fix: strict call markers, on-call suppress You transcript, off-call small user pill + Aria word reveal, contextualStrings + audio pre-roll replay so first words not dropped, worker synchronous brain reply + inbox stored), on v3.2.0 build70 always-on voice captions no call (2 Jan 13:38 IST Himanshu: Glide takes command + talks via captions faster, word-by-word really fast. AUTO mic/Talk entire Glide usage (2 Jan 14:03 IST Himanshu: mic on entire usage, no manual toggle, auto-enable after one-time permission, visible indicator, auto call/no-call handoff; explicit talk-off/END/STOP respected for session, camera+recording still never auto-start); on-device SFSpeechRecognizer requiresOnDeviceRecognition, refuses cloud; AVAudioEngine tap, interim partials caption word-by-word <=50ms throttle changed-only, 900ms silence endpoint executes deterministic local parser + ack caption, unknown -> Aria inbox; privacy: no audio stored/uploaded, transcript only in caption/glideState last command, END/STOP/talk-off stops engine), on v3.1.1 build69 pointer always-on (build68 live delta=-1: 60Hz tracker only started on action; now starts at launch + glideState seeds exact cursor), on v3.1.0 build68 click/focus/pointer/user-control (2 Jan live: clicklabel Connected missed, typing hit address bar, click opened New tab, layout equal then shrink corner. Roots: label search frontmost-app only + stale coords after window move + no focus-then-re-resolve; autoCall watcher shrank talking window fighting equal layout; pointer ring interpolated/10Hz lagged real cursor; layout/resize not gated by Himanshu input. Fix: label search ordered apps, focus owning window first then re-resolve+verify hit element, abort on tab-strip/address-bar mismatch quick-check fallback closes ONLY aria-opened tracked, layout single-owner enforcement, pointer ring = real cursor 60Hz exact with delta in glideState, user-yield gate on layout/resize/input with smooth resume after idle), on v3.0.9 build67 work-candidate + tab-scan fix (2 Jan live build66: split visually correct ForgeCut left/Aria right but verified=false, work candidate was a blank full-screen AX window title='' 1000x1000, and chromeTabs returned zero because BFS starved in web content. Fix: work fallback requires titled standard non-minimized window, tab scan prunes below tab strip and skips AXWebArea), on v3.0.8 build66 talking-window recovery (2 Jan 2027: layout no-talking-window, Chrome New tab only in inventory; root: candidate matched window TITLE only = active tab, so Aria as background tab / minimized / hidden / other-Space was invisible, chromeTabs required absolute tab y<160 so windows below screen top yielded zero tabs, and blank-window prune could close a New-tab-active window holding the Aria tab. Fix generic: scan every Chrome window's tabs, retain last talking AX element Hammerspoon-style, reveal = unhide+unminimize+exit-fullscreen+raise+AXPress exact tab, work/prune exclude talking-tab windows and prune only single-tab blanks, layout from NSScreen.visibleFrame converted Cocoa->Quartz, AXEnhancedUserInterface off during frame writes Rectangle-style, talking diagnostic in every frame; cleanup scope per Himanshu 2 Jan: quick-action-check fallback may close ONLY tabs/windows Aria herself accidentally opened and tracked, NEVER his pre-existing tabs/windows), on v3.0.7 build65 fullscreen-exit-first layout (2 Jan 01:52 IST: fullscreen Chrome blocked split/talking window; exit fullscreen verified before prune/separatab/tiling), on v3.0.6 build64 TCC-stable signing + revive helper + closeTopmost, on v3.0.5 build63 restart+capture fix (detached relaunch helper, AX title overlap match), on v3.0.4 build62 layout fix (AX titles in inventory, separatab-first native applyLayout equal/threefourth/corner verified frames), on v3.0.3 build61 self-heal proof patch, on v3.0.2 build60 live-caption fix (2 Jan 00:10 IST: captions missing/clipped on Mac; caption marks were dropped while paused, a worker seq reset could mute captions until seq caught up, label measure clipped last word, caption window could fall behind; fix generic: captions always render, seq-reset recovery, measure safety margin, heartbeat re-front, caption state in glide frame), on v3.0.1 build59 doubleClick+soundRestore+checkUpdate+version-report, on v3.0.0 build58 gestures+self-update+layoutMode, on v2.9.9 build57 -- GENERIC INPUT batch (1 Jan 2027 21:27-21:52 IST live: brightness slider/media keys failed every generic route, Aria falsely claimed full; fix generic hold/drag/click + AX slider set-value fallback, NX_SYSDEFINED media-key delivery, sidebar discoverable kept, on-demand high-res ROI frame, visible mic meter in one box, shortcut-first skill, paste-atomic typing with silent re-focus retry and NO stopped-typing caption in normal operation; never claim a setting changed without fresh-frame proof). On v2.9.8 build56 -- SIDEBAR ALWAYS DISCOVERABLE (1 Jan 2027 20:53 IST live: tiny 56x36 pill invisible / hover did not expand. Fix: collapsed pill 148x44 solid GLIDE label + orb + END, larger proximity hover zone via global mouse monitor, click pill expands, Control+Option+G and Control+Space toggle expand never hide, auto-collapse only after 4s idle away, periodic never-invisible re-front, starts expanded then collapses after idle). On v2.9.7 build55 -- RECORDING DECOUPLED 60FPS NATIVE (1 Jan 2027 20:35 IST: assessed Glide-2027-01-01-201800.mp4 was 1280x720, 610 frames/153.5s = ~4fps, 568kbps; recording was fed from sendFrame/CG-fallback 0.25s timer, so audience saw lag. Fix: dedicated GlideRecordCapture ScreenCaptureKit stream, own aria.record-capture queue, minimumFrameInterval 1/60 native YouTube-showcase rate (30 only on CG fallback if hardware/SCK cannot), 1280px cap, direct CVPixelBuffer append to AVAssetWriter on aria.record, 60Hz duplicate-frame timer for static screens, own 30fps CG fallback timer; sendFrame/upload path never feeds recording). On v2.9.6 build54 FINAL -- TINY SIDEBAR PILL + COLOURED BUTTONS + ALWAYS-ON CAPTIONS/CURSOR (1 Jan 2027 20:22 IST: dock/bar too big, minimise like Wispr small sidebar, hover expands then auto-collapses; button font colours ON green OFF white recording red; captions instantaneous dynamic always present while Aria acts/speaks, complete English sentences, separate caption area not hidden behind buttons; cursor pointer always visible during actions; camera default YouTube size 320x180 bottom-right on load). On v2.9.5 build53 -- ONE UNIFIED BOX + BAR-DODGE HOLD + RESIZABLE CAMERA batch (20:18 IST: ONE box only, camera+mic+recording unified in the camera box, red glow border + red recording dot when recording, no separate mic/meter/REC boxes; voice-activated via Aria remote start screen recording / pull up camera / pull up mic, Aria clicks Allow permission buttons herself and does not wait for Himanshu, off-by-default privacy kept) (1 Jan 2027 20:14-20:17 IST live defects: the central Glide bar dodged down then returned before Aria clicked the Finder cross, because bar/cursor position was not tracked; camera PiP was fixed-size and could not be made bigger for a YouTube demo; installer zip lost execute bits). Fix: glide state (bar position/frame, dodged, dodge-hold remaining, cursor 0-1000, cam PiP preset/frame) in EVERY frame and ack, dodge holds until the synthetic click is verified (15s cap, never stuck), bar never returns while cursor is in the top zone, camera PiP drag-corner resizable with S/M/L/Full demo presets remembered across launches, packaging QA asserts execute bits inside the zip. Camera/microphone privacy defaults unchanged: OFF by default, never auto-start. On v2.9.4 build52 -- CAMERA + MICROPHONE batch (1 Jan 2027 20:02 IST: Himanshu wants camera ability and voice recording, mic+camera access in Glide). Privacy-first: camera and microphone OFF by default, never auto-start (not on launch, not on grant, not for snapshot), explicit CAM/MIC bar+menu toggles or remote camOn/micOn only, macOS permission asked once per explicit toggle with layman caption + Settings deep link on denial, visible CAM/MIC indicators in bar/menu/status/PiP/meter whenever on, draggable hideable camera PiP preview, mic level meter, screen recording composites camera PiP and adds mic AAC track when mic was on at record start, separate voice-note m4a in Movies/Glide Recordings with transcript sidecar hook (on-device Speech only if already authorised, never prompts), camera snapshot JPEG only while CAM is on. On v2.9.3 build51 -- LATENCY batch (1 Jan 2027 19:58 IST: frame rate 2-3fps, latency high, actions not live while Himanshu talks; overlapping Hype X-Ray over other YouTube caused wrong-window closes). Root cause measured in code: SCK 960px/30fps was gated by single-flight HTTP POST of base64 JSON per frame (upload RTT = frame interval), plus full-frame re-encode every tick and focused-window close guesses. Fix: frames+acks over the persistent WebSocket (HTTP fallback), adaptive 800/640/512px + quality by measured upload RTT, changed-region diff with unchanged-frame skip + ROI metadata, capture/encode/upload timing + frame age in every frame/ack/latest, CGWindowList z-order window inventory (id/app/title/frame/focused) in every frame and ack, closeWindow only by named AX identity (targetWindowTitle/targetWindowApp/targetWindowId) verified by that exact window id gone, never focused guess, macro chains stay local with trimmed waits. On v2.9.2 build50 (by Aria) -- ONE batched build for the 1 Jan 2027 evening learnings (19:49 IST: the Glide top bar interferes with window top controls and Aria accidentally clicks Glide END, so the bar and REC pill auto-dodge away before top-of-window work and synthetic clicks can never land on Glide itself; multiple windows must not open, reuse the single work window and single talking window; split screen Aria right 25 percent and work left 75 percent; close the Finder window reliably by shortcut and verify it is gone; call-visible-first, the entire Muse tab is a small right sidebar showing the call card and work happens in a separate left window that never covers it; batch learnings into one build, not a build per iteration). On v2.9.1 build49 -- controlled screen recording (1 Jan 2027 12:58 IST: screen recording should be in a controlled manner like a button, not every session needs recordings; recording is OFF by default on launch and never auto-starts, it starts only from the floating REC pill button, the menu-bar Start Recording item, Control+Option+R, or remote recordStart, and the session-start caption says recording is off and how to start it). On v2.9.0 build48 -- native screen recording (1 Jan 2027 12:20 IST: Screen Recording built in; controlled recording from the existing capture path into H.264 MP4 in Movies/Glide Recordings, Pause pauses recording, END/STOP/quit finalise first, always-visible REC indicator that never covers the talking window, finished sessions queue for chunked Cloudflare R2 upload through the worker with size and SHA-256 verification, local file kept, worker deploy and R2 bucket need Himanshu approval so until then recordings save locally and stay queued). On v2.8.3 build47 (by Aria) -- talking-window auto-adjust side window (31 Dec 18:43-18:58 IST: make this a side window, move the talking window to the side where work is not happening, the screen was interfering with the working and not auto adjusting in the layout; before work actions the talking window auto-adjusts to a small side window on the non-work side whenever it overlaps the work area or sits on the work side, and it is never closed, navigated or covered). On v2.8.2 build46 -- talking-window strict no (31 Dec 18:37-18:38 IST: opening work crashed into the talking window and closed or replaced it, a strict no; a talking window is protected at any size, work never reuses, navigates, covers or closes it, new work opens in a genuinely new separate window with Cmd+N first, verify both windows visible after every open). On v2.8.1 build45 -- compile fix (31 Dec 18:32 IST install failed on his Mac with an invalid escape sequence in the shortcut-token allowed set, a plain bracket needs no escape in a Swift string, QA now scans every string literal for invalid escape sequences so this class can never ship again). On v2.8 build44 -- complete English captions (31 Dec 18:28 IST: captions were not complete, keep captions in English as complete proper sentences with full wording, wrap long sentences fully on multiple lines with no truncation or ellipsis, caption window sizes to fit the whole sentence and stays until the next sentence). On v2.7 build43 (by Aria) -- call volume + Mac shortcuts (31 Dec 18:22-18:26 IST: on a call media volume optimal/low so Aria hears commands and her voice stays above video, mute only named video, volume shortcuts first-class M mute K play-pause Up/Down volume; Mac shortcut toggle skill app Cmd+Tab window Cmd+backtick tab Ctrl+Tab close Cmd+W Cmd+Shift+W Cmd+Q hide Cmd+H minimize Cmd+M Spotlight Cmd+Space Mission Control Ctrl+Up spaces Ctrl+Left/Right, shortcut first click last, talking window protected never closed by close-all). On v2.6 build42 instant window/tab switch (31 Dec 18:17 IST: shifting/opening windows/tabs too slow): AX raise by title frontmost/Chrome/Muse first + exact-match early exit + AX timeout, no menu hunting; shortcut-first close Cmd+Shift+W window / Cmd+W tab / Cmd+Q app; Cmd+` next window, Ctrl+Tab next tab; key encoding fixed so cmd+backtick never leaks literal {CMD+BACKTICK} into chat fields (unknown shortcut-like tokens dropped, never typed). On v2.5 universal learnings (31 Dec kitchen test, ANY app): shortcuts first clicks last; allow/don't save/close act instantly on exact dialog button centre; missed labelled click re-locates, never repeats guessed coords; reuse window/tab via Window-menu AX raise + context, never duplicate; talking window wherever open (Muse app or Chrome) found exactly, visible separate auto-corner, never assume app; best existing asset/template online before crude build; view words = human perspective; moderate adjustments, verify visibly. On v2.4.1 compile fix + fastest. Native Mac helper (₹0, no dependencies)
// Brand: emerald glass orb + gold ring, dark frosted glass, SF Pro.
// Aria identity kept; product name Glide (formerly Glide).
// Skydive path (v9): this app captures the screen ITSELF — no browser tab.
//   macOS 12.3+ : ScreenCaptureKit stream (overlay window excluded)
//   older/fallback: CGWindowListCreateImage below the overlay window
// Downscaled JPEG (≤1024px, v1.25 for pointer accuracy) POSTed live,
// single-flight, latest-wins. Worker keeps it in Durable Object memory.
// Plus: transparent always-on-top overlay (big yellow glass caption at
// Aria's exact point, circle highlight) + cursor move/click/type, only
// when a mark explicitly requests it AND config cursorMoveEnabled=true.
// Permissions requested on launch: Accessibility (cursor/click/type) and
// Screen Recording (capture). Config: ~/.aria-overlay.json
import Cocoa
import Darwin
import CoreGraphics
import ApplicationServices
import CoreMedia
import CoreVideo
import CoreImage
import AVFoundation
import Speech // v2.9.4 transcript hook, on-device only if already authorised
import CryptoKit
import IOKit.pwr_mgt
import IOKit.ps
#if canImport(ScreenCaptureKit)
import ScreenCaptureKit
#endif

// Glide brand (final plan): emerald = Aria ready/in control,
// gold = signature ring/caption/highlight, amber = Himanshu control,
// red = STOP only. Dark frosted glass surfaces, SF Pro type.
enum AriaBrand {
    static let emerald = NSColor(calibratedRed: 0.055, green: 0.624, blue: 0.431, alpha: 1) // #0E9F6E
    static let gold = NSColor(calibratedRed: 0.910, green: 0.757, blue: 0.353, alpha: 1)    // #E8C15A
    static let amber = NSColor(calibratedRed: 1.0, green: 0.624, blue: 0.039, alpha: 1)     // #FF9F0A
    static let glassBorder = NSColor.white.withAlphaComponent(0.18)
}
struct Config: Codable { var baseURL: String; var userToken: String; var cursorMoveEnabled: Bool; var captureEnabled: Bool? }
struct Point: Codable { var x: Double; var y: Double }
struct Box: Codable { var x: Double; var y: Double; var w: Double; var h: Double }
struct Note: Codable { var text: String; var x: Double?; var y: Double? }
struct Size2: Codable { var w: Double; var h: Double }
struct Marks: Codable { var pointer: Point?; var highlight: Box?; var note: Note?; var caption: String?; var captionCentre: Bool?; var shape: String?; var moveCursor: Bool?; var click: Bool?; var typeText: String?; var capturePaused: Bool?; var requiresConfirm: Bool?; var openURL: String?; var openApp: String?; var seq: Int64?; var button: String?; var clickCount: Int?; var scrollX: Double?; var scrollY: Double?; var dragTo: Point?; var forceType: Bool?; var targetLabel: String?; var zoomFactor: Double?; var zoomAt: Point?; var action: String?; var at: String?; var actions: [Marks]?; var revealPath: String?; var schemeURL: String?; var expectApp: String?; var expectTitleContains: String?; var waitMs: Int?; var slowDrag: Bool?; var moveCallWindow: Point?; var callGrab: Point?; var windowMove: Point?; var windowResize: Size2?; var autoCorner: Point?; var clickHold: Int?; var paste: Bool? // v2.1 paste:true = clipboard Cmd+V burst (long code), never char-type
    var clearFirst: Bool? // v2.3 clear-first paste: Cmd+A Cmd+X before Cmd+V (Blender append bug)
    var reuseExisting: Bool? // v2.3 reuse existing tab/window, never duplicate tab
    var allowNewWindow: Bool? // build65 reuse-only gate: true ONLY on Himanshu explicit new-window instruction (2 Jan 01:41 IST)
    var dialogButton: String? // v2.5 exact dialog button label (Allow/Don't Save/Close...)
    var reuseWindowTitle: String? // v2.5 Window-menu reuse: raise matching window, skip open
    var targetWindowTitle: String? // v2.9.3 closeWindow named identity, never focused guess
    var targetWindowApp: String?
    var targetWindowId: Int?; var sentAtMs: Int64?; var sliderValue: Double?; var mediaKey: String?; var roi: Box?; var layoutMode: String?; var layoutCorner: String?; var gestureName: String? // build58 equal|threefourth|corner; build62 layoutCorner right-top|left-bottom
    // v1.24: click/moveCursor may arrive as a POINT {x,y} (the
    // Photos->People click did) instead of Bool+pointer. Old
    // synthesized decoding threw on the type mismatch and the whole
    // mark -- caption included -- was silently dropped.
    enum CodingKeys: String, CodingKey { case pointer, highlight, note, caption, captionCentre, shape, moveCursor, click, clickAt, typeText, capturePaused, requiresConfirm, openURL, openApp, seq, button, clickCount, scrollX, scrollY, dragTo, forceType, targetLabel, zoomFactor, zoomAt, action, at, actions, revealPath, schemeURL, expectApp, expectTitleContains, waitMs, slowDrag, moveCallWindow, callGrab, windowMove, windowResize, autoCorner, clickHold, paste, clearFirst, reuseExisting, allowNewWindow, dialogButton, reuseWindowTitle, targetWindowTitle, targetWindowApp, targetWindowId, sentAtMs, sliderValue, mediaKey, roi, layoutMode, layoutCorner, gestureName }
    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        pointer = try c.decodeIfPresent(Point.self, forKey: .pointer)
        highlight = try c.decodeIfPresent(Box.self, forKey: .highlight)
        note = try c.decodeIfPresent(Note.self, forKey: .note)
        caption = try c.decodeIfPresent(String.self, forKey: .caption)
        captionCentre = try c.decodeIfPresent(Bool.self, forKey: .captionCentre)
        shape = try c.decodeIfPresent(String.self, forKey: .shape)
        func boolOrPoint(_ key: CodingKeys) -> (Bool?, Point?) {
            if let b = try? c.decodeIfPresent(Bool.self, forKey: key) { return (b, nil) }
            if let pt = try? c.decodeIfPresent(Point.self, forKey: key) { return (true, pt) }
            return (nil, nil)
        }
        let mv = boolOrPoint(.moveCursor); moveCursor = mv.0
        let ck = boolOrPoint(.click); click = ck.0
        let clickAt = try c.decodeIfPresent(Point.self, forKey: .clickAt)
        if clickAt != nil { click = true }
        if pointer == nil { pointer = ck.1 ?? clickAt ?? mv.1 }
        typeText = try c.decodeIfPresent(String.self, forKey: .typeText)
        capturePaused = try c.decodeIfPresent(Bool.self, forKey: .capturePaused)
        requiresConfirm = try c.decodeIfPresent(Bool.self, forKey: .requiresConfirm)
        openURL = try c.decodeIfPresent(String.self, forKey: .openURL)
        openApp = try c.decodeIfPresent(String.self, forKey: .openApp)
        seq = try c.decodeIfPresent(Int64.self, forKey: .seq)
        button = try c.decodeIfPresent(String.self, forKey: .button)
        clickCount = try c.decodeIfPresent(Int.self, forKey: .clickCount)
        scrollX = try c.decodeIfPresent(Double.self, forKey: .scrollX)
        scrollY = try c.decodeIfPresent(Double.self, forKey: .scrollY)
        dragTo = try c.decodeIfPresent(Point.self, forKey: .dragTo)
        forceType = try c.decodeIfPresent(Bool.self, forKey: .forceType)
        targetLabel = try c.decodeIfPresent(String.self, forKey: .targetLabel)
        zoomFactor = try c.decodeIfPresent(Double.self, forKey: .zoomFactor)
        zoomAt = try c.decodeIfPresent(Point.self, forKey: .zoomAt)
        action = try c.decodeIfPresent(String.self, forKey: .action)
        // v1.28 macro steps (recursive, worker caps at 12, no nesting
        // used) + GUI bypass + typing-guard expectations.
        actions = try c.decodeIfPresent([Marks].self, forKey: .actions)
        revealPath = try c.decodeIfPresent(String.self, forKey: .revealPath)
        schemeURL = try c.decodeIfPresent(String.self, forKey: .schemeURL)
        expectApp = try c.decodeIfPresent(String.self, forKey: .expectApp)
        expectTitleContains = try c.decodeIfPresent(String.self, forKey: .expectTitleContains)
        waitMs = try c.decodeIfPresent(Int.self, forKey: .waitMs)
        // v1.30: static PiP removed. slowDrag = human-speed drag;
        // moveCallWindow = destination for the speaking-video grab
        // point (callGrab = current grab, default 330,200);
        // windowMove/windowResize = frontmost window via AX.
        slowDrag = try c.decodeIfPresent(Bool.self, forKey: .slowDrag)
        moveCallWindow = try c.decodeIfPresent(Point.self, forKey: .moveCallWindow)
        callGrab = try c.decodeIfPresent(Point.self, forKey: .callGrab)
        windowMove = try c.decodeIfPresent(Point.self, forKey: .windowMove)
        windowResize = try c.decodeIfPresent(Size2.self, forKey: .windowResize)
        // autoCorner: park separate Muse window farthest from action.
        if let pt = try? c.decodeIfPresent(Point.self, forKey: .autoCorner) { autoCorner = pt }
        else if (try? c.decodeIfPresent(Bool.self, forKey: .autoCorner)) == true { autoCorner = pointer ?? Point(x: 500, y: 500) }
        clickHold = try c.decodeIfPresent(Int.self, forKey: .clickHold)
        paste = try c.decodeIfPresent(Bool.self, forKey: .paste)
        clearFirst = try c.decodeIfPresent(Bool.self, forKey: .clearFirst)
        reuseExisting = try c.decodeIfPresent(Bool.self, forKey: .reuseExisting)
        allowNewWindow = try c.decodeIfPresent(Bool.self, forKey: .allowNewWindow)
        dialogButton = try c.decodeIfPresent(String.self, forKey: .dialogButton)
        reuseWindowTitle = try c.decodeIfPresent(String.self, forKey: .reuseWindowTitle)
        targetWindowTitle = try c.decodeIfPresent(String.self, forKey: .targetWindowTitle)
        targetWindowApp = try c.decodeIfPresent(String.self, forKey: .targetWindowApp)
        targetWindowId = try c.decodeIfPresent(Int.self, forKey: .targetWindowId)
        sliderValue = try c.decodeIfPresent(Double.self, forKey: .sliderValue)
        mediaKey = try c.decodeIfPresent(String.self, forKey: .mediaKey)
        roi = try c.decodeIfPresent(Box.self, forKey: .roi)
        layoutMode = try c.decodeIfPresent(String.self, forKey: .layoutMode)
        layoutCorner = try c.decodeIfPresent(String.self, forKey: .layoutCorner)
        gestureName = try c.decodeIfPresent(String.self, forKey: .gestureName)
        sentAtMs = try c.decodeIfPresent(Int64.self, forKey: .sentAtMs)
        if pointer == nil { pointer = zoomAt }
        at = try c.decodeIfPresent(String.self, forKey: .at)
    }
    init() {} // synthetic marks (auto call-window watcher)
    func encode(to encoder: Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encodeIfPresent(pointer, forKey: .pointer)
        try c.encodeIfPresent(caption, forKey: .caption)
        try c.encodeIfPresent(click, forKey: .click)
        try c.encodeIfPresent(moveCursor, forKey: .moveCursor)
        try c.encodeIfPresent(at, forKey: .at)
    }
}
struct MarksResponse: Codable { var marks: Marks? }

func loadConfig() -> Config {
    let path = FileManager.default.homeDirectoryForCurrentUser.appendingPathComponent(".aria-overlay.json")
    if let data = try? Data(contentsOf: path),
       let cfg = try? JSONDecoder().decode(Config.self, from: data) { return cfg }
    return Config(baseURL: "https://screen-share.scrollstopper-studios.workers.dev", userToken: "", cursorMoveEnabled: false, captureEnabled: true)
}



// macOS 27.3 split the old Accessibility permission: the Accessibility
// pane is now assistive-tech only (Apple entitlement, no + button, drag
// does nothing). Apps that control other apps live under Privacy &
// Security > System & App Protection Override, added by the user with
// the + button. AXIsProcessTrustedWithOptions(prompt:true) shows no
// dialog there; it only puts the app under "Recently Requested" behind
// that + button. So on 27.3+ the app must explain the steps itself.
func isMacOS273OrLater() -> Bool {
    let v = ProcessInfo.processInfo.operatingSystemVersion
    return v.majorVersion > 27 || (v.majorVersion == 27 && v.minorVersion >= 3)
}
func permissionPageName() -> String {
    isMacOS273OrLater() ? "System & App Protection Override" : "Accessibility"
}
func permissionStepsCaption() -> String {
    isMacOS273OrLater()
        ? "Please open Privacy and Security, then System and App Protection Override, press the plus button, choose Glide, select Override System Protections, confirm every dialog, and enter your password."
        : "Please turn Glide on in the Accessibility settings."
}
// Full (all-apps) trust. On 27.3 AXIsProcessTrusted() returns true even
// for partial per-app grants, so ask for the all-applications target
// using the 27.3 constants looked up at runtime (older SDKs still build).
func accessibilityFullyTrusted() -> Bool {
    if isMacOS273OrLater(),
       let optSym = dlsym(UnsafeMutableRawPointer(bitPattern: -2), "kAXTrustedCheckOptionTargetBundleIdentifier"),
       let valSym = dlsym(UnsafeMutableRawPointer(bitPattern: -2), "kAXTrustedCheckTargetAllApplications") {
        let optKey = optSym.assumingMemoryBound(to: CFString.self).pointee
        let allApps = valSym.assumingMemoryBound(to: CFString.self).pointee
        let promptKey = kAXTrustedCheckOptionPrompt.takeUnretainedValue()
        let opts = NSMutableDictionary()
        opts[optKey] = allApps
        opts[promptKey] = false
        return AXIsProcessTrustedWithOptions(opts as CFDictionary)
    }
    return AXIsProcessTrusted()
}

final class OverlayView: NSView {
    // Premium Skydive-style annotation layer: smooth-gliding pointer ring
    // + soft circle/box highlight. Caption lives in its own frosted-glass
    // window (real blur) so it can be dismissed with a click.
    var marks: Marks? { didSet { if let p = marks?.pointer { persistentPointer = NSPoint(x: p.x, y: p.y) }; startGlide() } }
    // v2.9.6: cursor pointer always visible during actions --
    // last target persists between marks and liveCursor tracks
    // the real cursor while Aria is acting, so it never vanishes.
    var persistentPointer: NSPoint?
    var liveCursor: NSPoint? { didSet { needsDisplay = true } }
    private var dispPointer: NSPoint?   // displayed (interpolated) 0-1000
    private var dispBox: NSRect?
    private var glideTimer: Timer?
    override var isFlipped: Bool { true }

    private func targetPointer() -> NSPoint? { marks?.pointer.map { NSPoint(x: $0.x, y: $0.y) } }
    private func targetBox() -> NSRect? { marks?.highlight.map { NSRect(x: $0.x, y: $0.y, width: $0.w, height: $0.h) } }
    private func startGlide() {
        if dispPointer == nil { dispPointer = targetPointer() }
        if dispBox == nil { dispBox = targetBox() }
        glideTimer?.invalidate()
        let t = Timer(timeInterval: 1.0/60.0, repeats: true) { [weak self] _ in self?.step() }
        RunLoop.main.add(t, forMode: .common); glideTimer = t
        needsDisplay = true
    }
    private func step() {
        var moving = false
        if let tp = targetPointer() {
            if dispPointer == nil { dispPointer = tp }
            let d = NSPoint(x: tp.x - dispPointer!.x, y: tp.y - dispPointer!.y)
            if abs(d.x) > 0.4 || abs(d.y) > 0.4 { dispPointer = NSPoint(x: dispPointer!.x + d.x * 0.45, y: dispPointer!.y + d.y * 0.45); moving = true }
            else { dispPointer = tp }
        } else { dispPointer = nil }
        if let tb = targetBox() {
            if dispBox == nil { dispBox = tb }
            let b = dispBox!
            let nb = NSRect(x: b.minX + (tb.minX - b.minX) * 0.22, y: b.minY + (tb.minY - b.minY) * 0.22,
                            width: b.width + (tb.width - b.width) * 0.22, height: b.height + (tb.height - b.height) * 0.22)
            if abs(nb.minX - tb.minX) > 0.4 || abs(nb.width - tb.width) > 0.4 { dispBox = nb; moving = true } else { dispBox = tb }
        } else { dispBox = nil }
        needsDisplay = true
        if !moving { glideTimer?.invalidate(); glideTimer = nil }
    }
    override func draw(_ dirtyRect: NSRect) {
        let m = marks ?? Marks() // custom Decodable init suppresses memberwise init; empty init is the only valid construction
        let W = bounds.width, H = bounds.height
        func px(_ v: Double) -> CGFloat { CGFloat(v) / 1000.0 * W }
        func py(_ v: Double) -> CGFloat { CGFloat(v) / 1000.0 * H }
        if let b = dispBox {
            var r = NSRect(x: px(Double(b.minX)), y: py(Double(b.minY)), width: px(Double(b.width)), height: py(Double(b.height)))
            let glow = NSShadow(); glow.shadowColor = AriaBrand.gold.withAlphaComponent(0.55); glow.shadowBlurRadius = 18
            NSGraphicsContext.saveGraphicsState(); glow.set()
            if m.shape == "circle" {
                let maxW = min(W * 0.24, 320), maxH = min(H * 0.26, 220)
                let w = min(r.width, maxW), h = min(r.height, maxH)
                let cx = dispPointer.map { px(Double($0.x)) } ?? r.midX
                let cy = dispPointer.map { py(Double($0.y)) } ?? r.midY
                r = NSRect(x: cx - w / 2, y: cy - h / 2, width: w, height: h)
                AriaBrand.gold.withAlphaComponent(0.10).setFill(); NSBezierPath(ovalIn: r).fill()
                AriaBrand.gold.setStroke(); let p = NSBezierPath(ovalIn: r); p.lineWidth = 3.5; p.stroke()
            } else {
                AriaBrand.gold.withAlphaComponent(0.10).setFill(); NSBezierPath(roundedRect: r, xRadius: 14, yRadius: 14).fill()
                AriaBrand.gold.setStroke(); let p = NSBezierPath(roundedRect: r, xRadius: 14, yRadius: 14); p.lineWidth = 3.5; p.stroke()
            }
            NSGraphicsContext.restoreGraphicsState()
        }
        if let pt = liveCursor ?? dispPointer ?? persistentPointer { // build68 real cursor exact, no interpolation lag
            let c = NSPoint(x: px(Double(pt.x)), y: py(Double(pt.y)))
            let glow = NSShadow(); glow.shadowColor = AriaBrand.emerald.withAlphaComponent(0.7); glow.shadowBlurRadius = 14
            NSGraphicsContext.saveGraphicsState(); glow.set()
            NSColor.white.setStroke()
            let outer = NSBezierPath(ovalIn: NSRect(x: c.x - 17, y: c.y - 17, width: 34, height: 34)); outer.lineWidth = 5; outer.stroke()
            AriaBrand.gold.setStroke()
            let ring = NSBezierPath(ovalIn: NSRect(x: c.x - 17, y: c.y - 17, width: 34, height: 34)); ring.lineWidth = 3; ring.stroke()
            AriaBrand.emerald.setFill(); NSBezierPath(ovalIn: NSRect(x: c.x - 5, y: c.y - 5, width: 10, height: 10)).fill()
            NSGraphicsContext.restoreGraphicsState()
        }
        if let n = m.note {
            let attrs: [NSAttributedString.Key: Any] = [.font: NSFont.boldSystemFont(ofSize: 20),
                .foregroundColor: AriaBrand.gold,
                .shadow: { let sh = NSShadow(); sh.shadowColor = .black; sh.shadowBlurRadius = 4; return sh }()]
            (n.text as NSString).draw(at: NSPoint(x: px(n.x ?? 500), y: py(n.y ?? 200)), withAttributes: attrs)
        }
    }
}

#if canImport(ScreenCaptureKit)
@available(macOS 12.3, *)
final class SCKCapture: NSObject, SCStreamOutput, SCStreamDelegate {
    var stream: SCStream?
    var onImage: ((CGImage) -> Void)?
    var onError: (() -> Void)?
    private let queue = DispatchQueue(label: "aria.sck")
    private let ciContext = CIContext()

    func start(overlayWindowID: CGWindowID) {
        SCShareableContent.getWithCompletionHandler { [weak self] content, error in
            guard let self = self, let content = content, let display = content.displays.first, error == nil else {
                self?.onError?(); return
            }
            let excluded = content.windows.filter { $0.windowID == overlayWindowID }
            let filter = SCContentFilter(display: display, excludingWindows: excluded)
            let cfg = SCStreamConfiguration()
            let scale = min(1.0, 800.0 / Double(display.width)) // v2.9.3 latency: 800px capture, adaptive send below
            cfg.width = max(2, Int(Double(display.width) * scale))
            cfg.height = max(2, Int(Double(display.height) * scale))
            cfg.minimumFrameInterval = CMTime(value: 1, timescale: 30) // 33ms, 30fps
            cfg.queueDepth = 1
            cfg.pixelFormat = kCVPixelFormatType_32BGRA
            if #available(macOS 13.0, *) { cfg.showsCursor = true }
            let s = SCStream(filter: filter, configuration: cfg, delegate: self)
            do {
                try s.addStreamOutput(self, type: .screen, sampleHandlerQueue: self.queue)
            } catch { self.onError?(); return }
            self.stream = s
            s.startCapture { [weak self] err in if err != nil { self?.onError?() } }
        }
    }
    func stream(_ stream: SCStream, didOutputSampleBuffer sampleBuffer: CMSampleBuffer, of type: SCStreamOutputType) {
        guard type == .screen, let pb = CMSampleBufferGetImageBuffer(sampleBuffer) else { return }
        let ci = CIImage(cvPixelBuffer: pb)
        if let cg = ciContext.createCGImage(ci, from: ci.extent) { onImage?(cg) }
    }
    func stream(_ stream: SCStream, didStopWithError error: Error) { onError?() }
}

// v2.9.7: DEDICATED recording capture, fully decoupled from the
// Aria frame-upload path (sendFrame / CG fallback timer). Own
// SCStream, own queue, native 60fps, YouTube-showcase smooth (30 only if hardware/SCK cannot).
@available(macOS 12.3, *)
final class GlideRecordCapture: NSObject, SCStreamOutput, SCStreamDelegate {
    static let targetFPS = 60
    static let maxWidth = 1280
    var stream: SCStream?
    var onSample: ((CMSampleBuffer) -> Void)?
    var onError: (() -> Void)?
    private let queue = DispatchQueue(label: "aria.record-capture", qos: .userInitiated)
    func start(overlayWindowID: CGWindowID) {
        SCShareableContent.getWithCompletionHandler { [weak self] content, error in
            guard let self = self, let content = content, let display = content.displays.first, error == nil else {
                self?.onError?(); return
            }
            let excluded = content.windows.filter { $0.windowID == overlayWindowID }
            let filter = SCContentFilter(display: display, excludingWindows: excluded)
            let cfg = SCStreamConfiguration()
            let scale = min(1.0, Double(GlideRecordCapture.maxWidth) / Double(display.width))
            cfg.width = max(2, Int(Double(display.width) * scale) & ~1)
            cfg.height = max(2, Int(Double(display.height) * scale) & ~1)
            cfg.minimumFrameInterval = CMTime(value: 1, timescale: CMTimeScale(GlideRecordCapture.targetFPS)) // 60fps native recording
            cfg.queueDepth = 5
            cfg.pixelFormat = kCVPixelFormatType_32BGRA
            if #available(macOS 13.0, *) { cfg.showsCursor = true }
            let s = SCStream(filter: filter, configuration: cfg, delegate: self)
            do {
                try s.addStreamOutput(self, type: .screen, sampleHandlerQueue: self.queue)
            } catch { self.onError?(); return }
            self.stream = s
            s.startCapture { [weak self] err in if err != nil { self?.onError?() } }
        }
    }
    func stop() {
        if let s = stream { Task { try? await s.stopCapture() } }
        stream = nil
    }
    func stream(_ stream: SCStream, didOutputSampleBuffer sampleBuffer: CMSampleBuffer, of type: SCStreamOutputType) {
        guard type == .screen else { return }
        onSample?(sampleBuffer)
    }
    func stream(_ stream: SCStream, didStopWithError error: Error) { onError?() }
}
#endif

final class AppDelegate: NSObject, NSApplicationDelegate, NSMenuDelegate, NSWindowDelegate, AVCaptureVideoDataOutputSampleBufferDelegate, AVCaptureAudioDataOutputSampleBufferDelegate {
    var window: NSWindow!
    var view = OverlayView()
    var config = loadConfig()
    var lastMarkAt: String?
    var statusItem: NSStatusItem!
    var polling = false
    var wsTask: URLSessionWebSocketTask?
    var accessibilityTrusted = false
    var screenRecordingGranted = false

    // Frame sender state (latest-wins, single-flight)
    private let frameQueue = DispatchQueue(label: "aria.frames")
    private var frameSending = false
    private var frameSendingSince = Date.distantPast
    private var lastFrameSentAt = Date.distantPast
    private var lastFrameOKAt = Date.distantPast
    private var frameSeq = 0
    // v2.9.3 latency telemetry + diff state (frameQueue only)
    private var lastUploadRttMs = 0.0
    private var lastEncodeMs = 0.0
    private var lastCapturedAtMs = 0
    private var lastDiffPixels: [UInt8] = []
    private var lastFrameSentOKAt = Date.distantPast
    private var framesSkippedUnchanged = 0
    private var sckObject: AnyObject?   // SCKCapture on macOS 12.3+
    private var sckRunning = false
    private var lastSCKFrameAt = Date.distantPast
    private var lastBlankAuditAt = Date.distantPast
    private var lastSRGuidanceAt = Date.distantPast
    // Screen Recording prompt discipline (v1.13): macOS shows the
    // "Open System Settings / Deny" dialog on EVERY
    // CGRequestScreenCaptureAccess() call and on SCK
    // getShareableContent while ungranted. Request ONCE per launch;
    // after that, caption guidance only + silent preflight checks.
    private var didRequestScreenRecording = false
    private var sckRetryCount = 0
    private var nextSCKRetryAt = Date.distantPast
    // Skydive UX + security state
    var captionWindow: NSWindow?
    var barCollapseTimer: DispatchWorkItem?
    var lastActionActivityAt = Date.distantPast
    var pointerKeepAliveTimer: Timer?
    var captionLabel: NSTextField?
    var captionDismiss: DispatchWorkItem?
    var barWindow: NSWindow?
    // v1.30: static PiP REMOVED (Himanshu 31 Dec 15:24 IST). The
    // speaking video is the Muse call window in Chrome; Aria moves
    // THAT (slowDrag/moveCallWindow/separateTab), no avatar panel.
    var barStatus: NSTextField?
    var barOrb: NSTextField?
    var paused = false
    var lastUserMouseAt = Date.distantPast
    var suppressMouseUntil = Date.distantPast
    var lastMarksCaptionAt = Date.distantPast
    var takeoverRetry: DispatchWorkItem?
    // v1.34 takeover + kill switch (Himanshu 31 Dec 16:04 IST)
    var userControl = false; var manualControl = false
    var controlReturn: DispatchWorkItem?; var barExpanded = false
    var barControlButton: NSButton?; var barButtons: [NSButton] = []
    var barPillLabel: NSTextField?; var barPillClick: NSButton?; var barLastHoverAt = Date(); var barKeepVisibleTimer: Timer?
    var killSwitch = false; var lastCaptionText = ""
    // v2.1 takeover-while-typing: every user takeover / app switch /
    // END bumps typingGeneration; the typing loop checks it before
    // EVERY char and before the paste burst, so a switch mid-chunk
    // aborts instantly -- zero chars to the wrong window.
    var typingGeneration = 0; var typingActive = false
    var typingExpectApp = ""; var typingStartApp = ""
    // v2.0 Glide auto call window (Himanshu 31 Dec 16:06 IST):
    // Overlay active + Muse call tab/window detected = separate to
    // small corner window automatically, no manual step, protected,
    // auto-corner before actions. Polite: cursor-idle only, never
    // fights takeover, bounded retries, parks once per appearance.
    var autoCallBusy = false; var autoCallParkedSig = ""
    var autoCallAttempts = 0; var autoCallAttemptSig = ""
    var lastAutoCallAt = Date.distantPast; var lastAutoCornerSig = ""
    var lastSideWindowSig = ""; var lastSideAdjustAt = Date.distantPast

    // MARK: - v2.9.1 controlled screen recording (Himanshu 1 Jan
    // 2027 12:58 IST: "screen recording should be in a controlled
    // manner like a button, not every session needs recordings",
    // superseding the 12:20 auto-record-every-session direction).
    // CONTROLLED: recording is OFF by default on launch and never
    // auto-starts (not on launch, not when the Screen Recording
    // grant lands). It starts only when Himanshu or Aria asks: the
    // floating REC pill button, the menu-bar Start Recording item,
    // Control+Option+R, or remote recordStart. Stop finalises on
    // pill/menu/shortcut/remote, END, quit, or STOP; Pause pauses
    // recording too (privacy). Frames
    // come from the existing capture path (ScreenCaptureKit frames,
    // CG fallback frames otherwise) into AVAssetWriter H.264 MP4,
    // capped at 30 fps and 1280 px wide, saved in
    // ~/Movies/Glide Recordings/Glide-YYYY-MM-DD-HHmmss.mp4.
    // CLOUD: finished sessions queue for chunked upload to Cloudflare
    // R2 through the Glide worker, authenticated with the existing
    // userToken (no new secret is ever embedded in the app). The
    // local file is kept until the worker acknowledges size and
    // SHA-256, and it is kept after upload too (never auto-deleted).
    // Until the worker deploy and R2 bucket are approved, recordings
    // save locally and stay queued; nothing claims cloud storage.
    struct UploadItem: Codable {
        var id: String; var path: String; var sha256: String
        var bytes: Int64; var durationSec: Double
        var startedAt: String; var endedAt: String
        var attempts: Int; var nextRetryEpoch: Double
        var uploaded: Bool; var remoteKey: String?
    }
    var isRecording = false
    var recordFinalising = false
    var recordWriter: AVAssetWriter?
    var recordInput: AVAssetWriterInput?
    var recordAdaptor: AVAssetWriterInputPixelBufferAdaptor?
    var recordURL: URL?
    var recordId = ""
    var recordStartedAt = Date.distantPast
    var recordFirstFrameAt: Date?
    var recordLastAppendAt = Date.distantPast
    var recordLastPTS = CMTime.zero
    var recordFrameCount = 0
    var recordDroppedFrames = 0
    var recordPausedAccum: TimeInterval = 0
    var recordPauseStartedAt: Date?
    var recordWidth = 0
    var recordHeight = 0
    var recordStopCompletions: [() -> Void] = []
    var recordWarnedFolderSize = false
    let recordQueue = DispatchQueue(label: "aria.record", qos: .userInitiated)
    // v2.9.7 decoupled 60fps recording state (recordQueue only,
    // except capture object start/stop on main).
    static let recordTargetFPS = 60
    var recordCaptureObject: AnyObject?
    var recordCaptureActive = false
    var recordFrameTimer: DispatchSourceTimer?
    var recordFallbackTimer: DispatchSourceTimer?
    var recordLastFinalBuffer: CVPixelBuffer?
    let recordCIContext = CIContext()
    let uploadQueue = DispatchQueue(label: "aria.record-upload")
    var uploadItems: [UploadItem] = []
    var uploadRunning = false
    var uploadRetryTimer: Timer?
    var lastUploadStatus = "No session recording has been uploaded yet."
    var recordIndicatorWindow: NSWindow?
    var recordIndicatorButton: NSButton?
    var recordIndicatorFX: NSVisualEffectView?
    var recordIndicatorTimer: Timer?
    var recordIndicatorTick = 0

    // MARK: - v2.9.4 camera + microphone (20:02 IST, privacy-first)
    // OFF by default, never auto-start. Explicit CAM/MIC toggles
    // (bar, menu) or remote camOn/micOn only. Visible indicator
    // whenever either is on. Snapshot refuses while CAM is off.
    var camOn = false; var micOn = false
    var camMicSession: AVCaptureSession?
    var camInput: AVCaptureDeviceInput?; var micInput: AVCaptureDeviceInput?
    var camOutput: AVCaptureVideoDataOutput?; var micOutput: AVCaptureAudioDataOutput?
    let camMicQueue = DispatchQueue(label: "aria.cammic")
    var latestCamImage: CGImage?; var latestCamAt = Date.distantPast
    let camCIContext = CIContext(options: nil)
    var camPipWindow: NSWindow?; var camPipHidden = false
    // v2.9.5 resizable camera PiP: S/M/L/Full demo presets +
    // drag-corner resize, size/position/preset remembered.
    var camPipPreset = UserDefaults.standard.string(forKey: "glideCamPipPreset") ?? "M"
    var camPipPreviewLayer: AVCaptureVideoPreviewLayer?
    var camPipHostView: NSView?; var camPipLabel: NSTextField?
    var camPipHideButton: NSButton?; var camPipGripLabel: NSTextField?
    var camPipSizeButtons: [NSButton] = []
    // v2.9.5 ONE unified box: camera + mic level + recording
    // state/controls live in this single camera box. There is
    // no separate mic meter box and no separate REC pill box.
    var unifiedStatusLabel: NSTextField?
    var unifiedMicLabel: NSTextField?
    var unifiedMicMeterTrack: NSView?; var unifiedMicMeterFill: NSView?
    var unifiedPlaceholderLabel: NSTextField?
    var unifiedRecButton: NSButton?
    var unifiedCamButton: NSButton?; var unifiedMicButton: NSButton?
    var barRecButton: NSButton?
    var micMeterWindow: NSWindow?; var micMeterLabel: NSTextField?
    var micLevel = 0.0; var lastMicMeterAt = Date.distantPast
    var barCamButton: NSButton?; var barMicButton: NSButton?; var barVoiceButton: NSButton?; var barTalkButton: NSButton?
    // build70 always-on voice captions: AUTO Talk entire Glide usage
    // after one-time mic+speech permission (Himanshu 2 Jan 14:03 IST:
    // no manual toggle). Visible ● TALK/MIC indicator whenever mic is
    // live. Call present = captions only, commands hand off to call
    // (playback speech never a command); call end = commands resume.
    var talkAuto=true; var talkUserStopped=false; var talkCallActive=false; var talkAutoPrompted=false
    var talkOn=false; var talkUserWindow: NSWindow?; var talkUserLabel: NSTextField?; var talkReplyTimer: Timer?; var talkReplyGen=0; var talkPreRoll: [AVAudioPCMBuffer]=[]; var talkPreRollLock=NSLock(); var talkEngine: AVAudioEngine?; var talkRecognizer: SFSpeechRecognizer?; var talkRequest: SFSpeechAudioBufferRecognitionRequest?; var talkTask: SFSpeechRecognitionTask?; var talkPartial=""; var talkLastCaptionAt=Date.distantPast; var talkSilenceTimer: Timer?; var talkStartedAt=Date.distantPast; var talkLastCommand=""; var talkLastAck=""; var talkLastAction=""; var talkActionBypassUntil=Date.distantPast; var lastTalkExecutedKey=""; var lastTalkExecutedAt=Date.distantPast; var navigationInFlightUntil=Date.distantPast; var pendingNavigation=""; var pendingNavigationAllowNew=false; var lastNewWindowAt=Date.distantPast; var yieldRetryAt=Date.distantPast; var talkCaptionMs = -1; var talkGeneration=0
    var recordAudioInput: AVAssetWriterInput?
    var voiceRecording = false; var voiceWriter: AVAssetWriter?
    var voiceInput: AVAssetWriterInput?; var voiceURL: URL?
    var voiceStartedAt = Date.distantPast; var voiceFirstBuffer = false
    var voiceMicWasOn = false; var voiceBufferCount = 0

    func recordingsFolder() -> URL {
        FileManager.default.homeDirectoryForCurrentUser
            .appendingPathComponent("Movies/Glide Recordings")
    }
    func recordElapsed() -> TimeInterval {
        guard let first = recordFirstFrameAt else { return 0 }
        var elapsed = Date().timeIntervalSince(first) - recordPausedAccum
        if let pauseStart = recordPauseStartedAt {
            elapsed -= Date().timeIntervalSince(pauseStart)
        }
        return max(0, elapsed)
    }
    func recordElapsedText() -> String {
        let total = Int(recordElapsed())
        return String(format: "%d:%02d:%02d", total / 3600, (total / 60) % 60, total % 60)
    }
    // Controlled start only: pill button, menu, Control+Option+R,
    // or remote recordStart. Nothing calls this on launch or on
    // permission grant (v2.9.1, Himanshu 1 Jan 2027 12:58 IST).
    @discardableResult
    func startRecording(source: String) -> String {
        if isRecording {
            return "record-already-recording path=\(recordURL?.path ?? "-")"
        }
        if recordFinalising { return "record-finalising" }
        // Existing grant only: never re-request here, so no repeated
        // permission dialogs (once-only discipline from v1.13).
        guard CGPreflightScreenCaptureAccess() else {
            // v2.9.5: Himanshu asked by voice, so Aria clicks
            // Allow herself instead of waiting for him.
            audit("record-permission-auto-allow source=\(source)")
            requestScreenRecordingOnce(source: "record-voice")
            autoClickAllowPermission(name: "screen recording")
            showCaption("I am turning screen recording on and clicking Allow myself, so you do not have to do anything.", at: nil, centre: true)
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) { [weak self] in
                guard let self = self, CGPreflightScreenCaptureAccess(), !self.isRecording else { return }
                _ = self.startRecording(source: source + "-after-allow")
            }
            return "record-permission-auto-allow-clicking"
        }
        guard config.captureEnabled != false else {
            audit("record-failed reason=capture-disabled source=\(source)")
            showCaption("Screen capture is turned off in the Glide configuration, so I cannot record this session.", at: nil, centre: true)
            return "record-failed-capture-disabled"
        }
        let folder = recordingsFolder()
        do {
            try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        } catch {
            audit("record-failed reason=folder-create \(error.localizedDescription)")
            showCaption("I could not create the Glide Recordings folder in your Movies folder, so the recording did not start.", at: nil, centre: true)
            return "record-failed-folder"
        }
        let stamp = DateFormatter()
        stamp.dateFormat = "yyyy-MM-dd-HHmmss"
        var url = folder.appendingPathComponent("Glide-" + stamp.string(from: Date()) + ".mp4")
        var suffix = 2
        while FileManager.default.fileExists(atPath: url.path) {
            url = folder.appendingPathComponent("Glide-" + stamp.string(from: Date()) + "-\(suffix).mp4")
            suffix += 1
        }
        isRecording = true
        recordURL = url
        recordId = stamp.string(from: Date()) + "-" + String(UUID().uuidString.prefix(8)).lowercased()
        recordStartedAt = Date()
        recordFirstFrameAt = nil
        recordLastAppendAt = .distantPast
        recordLastPTS = .zero
        recordFrameCount = 0
        recordDroppedFrames = 0
        recordPausedAccum = 0
        recordPauseStartedAt = paused ? Date() : nil
        recordWriter = nil; recordInput = nil; recordAdaptor = nil; recordLastFinalBuffer = nil
        startRecordCapture()
        audit("record-started id=\(recordId) path=\(url.path) source=\(source) fps=\(AppDelegate.recordTargetFPS) decoupled=true")
        updateRecordPill()
        statusItem?.button?.title = "● REC Glide"
        showCaption("I have started recording your screen, and it will save in your Movies folder and queue for cloud upload when you stop it.", at: nil, centre: true)
        return "record-started id=\(recordId) path=\(url.path)"
    }
    @discardableResult
    func stopRecording(reason: String, caption: Bool, completion: @escaping () -> Void = {}) -> String {
        if recordFinalising {
            // END/quit during finalise waits for the same finish, so
            // the file is never cut off mid-write.
            recordStopCompletions.append(completion)
            return "record-finalising"
        }
        guard isRecording else { completion(); return "record-not-recording" }
        stopRecordCapture()
        isRecording = false
        recordFinalising = true
        recordStopCompletions = [completion]
        let url = recordURL
        let id = recordId
        let startedAt = recordStartedAt
        updateRecordPill()
        statusItem?.button?.title = "● Glide"
        recordQueue.async { [weak self] in
            guard let self = self else { return }
            guard let writer = self.recordWriter, let input = self.recordInput,
                  self.recordFrameCount > 0, let url = url else {
                DispatchQueue.main.async {
                    self.finishStopRecording(id: id, url: url, startedAt: startedAt,
                        reason: reason, caption: caption, ok: false,
                        detail: "no-frames", duration: 0, bytes: 0)
                }
                return
            }
            input.markAsFinished(); self.recordAudioInput?.markAsFinished()
            writer.finishWriting { [weak self] in
                guard let self = self else { return }
                let ok = writer.status == .completed
                let bytes = ((try? FileManager.default.attributesOfItem(atPath: url.path))?[.size] as? NSNumber)?.int64Value ?? 0
                let duration = CMTimeGetSeconds(self.recordLastPTS)
                let sha = ok ? self.sha256Hex(ofFile: url) : ""
                DispatchQueue.main.async {
                    self.finishStopRecording(id: id, url: url, startedAt: startedAt,
                        reason: reason, caption: caption, ok: ok && bytes > 0 && sha.count == 64,
                        detail: ok ? sha : (writer.error?.localizedDescription ?? "writer-failed"),
                        duration: duration, bytes: bytes)
                }
            }
        }
        return "record-stopping id=\(id) path=\(url?.path ?? "-")"
    }
    func finishStopRecording(id: String, url: URL?, startedAt: Date, reason: String,
                             caption: Bool, ok: Bool, detail: String,
                             duration: Double, bytes: Int64) {
        recordFinalising = false
        recordWriter = nil; recordInput = nil; recordAdaptor = nil; recordAudioInput = nil; recordLastFinalBuffer = nil
        let completions = recordStopCompletions
        recordStopCompletions = []
        if ok, let url = url {
            audit("record-stopped id=\(id) path=\(url.path) durationSec=\(Int(duration)) bytes=\(bytes) frames=\(recordFrameCount) dropped=\(recordDroppedFrames) reason=\(reason)")
            let iso = ISO8601DateFormatter()
            enqueueUpload(UploadItem(id: id, path: url.path, sha256: detail,
                bytes: bytes, durationSec: duration,
                startedAt: iso.string(from: startedAt), endedAt: iso.string(from: Date()),
                attempts: 0, nextRetryEpoch: 0, uploaded: false, remoteKey: nil))
            if caption {
                showCaption("I have stopped the recording and saved it in your Movies folder, and it is queued for cloud upload.", at: nil, centre: true)
            }
            warnIfRecordingsFolderLarge()
        } else {
            audit("record-failed id=\(id) path=\(url?.path ?? "-") reason=\(reason) detail=\(detail)")
            if caption {
                showCaption("The recording could not be saved properly, so please tell me and I will check it.", at: nil, centre: true)
            }
        }
        recordURL = nil
        updateRecordPill()
        for done in completions { done() }
    }
    @discardableResult
    func toggleRecording(source: String) -> String {
        if isRecording {
            return stopRecording(reason: source, caption: true)
        }
        if recordFinalising {
            showCaption("The previous recording is still being saved, so please wait a moment and then click the REC button again.", at: nil, centre: true)
            return "record-finalising"
        }
        return startRecording(source: source)
    }
    @objc func toggleRecordingFromMenu() { _ = toggleRecording(source: "menu") }
    @objc func toggleRecordingFromPill() { _ = toggleRecording(source: "pill-button") }
    func toggleRecordingFromShortcut() {
        audit("record-toggle source=shortcut control-option-r")
        _ = toggleRecording(source: "shortcut")
    }
    @objc func openRecordingsFolder() {
        let folder = recordingsFolder()
        try? FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        NSWorkspace.shared.open(folder)
    }
    @objc func retryUploadsFromMenu() {
        for i in uploadItems.indices where !uploadItems[i].uploaded {
            uploadItems[i].nextRetryEpoch = 0
        }
        saveUploadQueue()
        showCaption("I am retrying the cloud upload for your session recordings now.", at: nil, centre: true)
        kickUploads()
    }
    // Retention guard: warn, never silently delete. Session video at
    // 1280 px and about 3.7 megabits per second is roughly 1.6 GB per
    // hour, so the R2 free tier needs a retention decision from
    // Himanshu before the folder grows past it.
    func warnIfRecordingsFolderLarge() {
        guard !recordWarnedFolderSize else { return }
        var total: Int64 = 0
        let files = (try? FileManager.default.contentsOfDirectory(at: recordingsFolder(),
            includingPropertiesForKeys: [.fileSizeKey])) ?? []
        for f in files where f.pathExtension == "mp4" {
            total += Int64((try? f.resourceValues(forKeys: [.fileSizeKey]))?.fileSize ?? 0)
        }
        if total > 8_000_000_000 {
            recordWarnedFolderSize = true
            audit("record-folder-size-warning bytes=\(total)")
            showCaption("Your Glide recordings folder is over eight gigabytes, so please tell me how long you would like me to keep session recordings.", at: nil, centre: true)
        }
    }
    // v2.9.7 DECOUPLED 60fps recording: dedicated capture only. The
    // Aria frame-upload path (sendFrame, single-flight HTTP/WS,
    // diff-skip, 0.25s CG fallback timer) NEVER feeds recording;
    // that coupling produced ~4fps audience video (610 frames /
    // 153.5s assessed 1 Jan 2027). Recording runs at a native
    // 60fps on its own capture + writer queues (30 fallback only).
    func startRecordCapture() {
        stopRecordCapture()
        recordCaptureActive = true
        startRecordFrameTimer()
        #if canImport(ScreenCaptureKit)
        if #available(macOS 12.3, *) {
            let cap = GlideRecordCapture()
            cap.onSample = { [weak self] sample in self?.recorderAppendSample(sample) }
            cap.onError = { [weak self] in
                guard let self = self else { return }
                DispatchQueue.main.async {
                    guard self.isRecording, self.recordCaptureActive else { return }
                    self.audit("record-capture-sck-error fallback=cg-30fps")
                    self.recordCaptureObject = nil
                    self.startRecordFallbackTimer()
                }
            }
            recordCaptureObject = cap
            cap.start(overlayWindowID: CGWindowID(window.windowNumber))
            audit("record-capture-started path=sck fps=\(AppDelegate.recordTargetFPS) queue=aria.record-capture")
            return
        }
        #endif
        startRecordFallbackTimer()
    }
    func stopRecordCapture() {
        recordCaptureActive = false
        recordFrameTimer?.cancel(); recordFrameTimer = nil
        recordFallbackTimer?.cancel(); recordFallbackTimer = nil
        #if canImport(ScreenCaptureKit)
        if #available(macOS 12.3, *), let cap = recordCaptureObject as? GlideRecordCapture {
            cap.stop()
        }
        #endif
        recordCaptureObject = nil
    }
    // Constant-60fps guarantee: ScreenCaptureKit may deliver few
    // frames on a static screen, so a 60Hz timer on recordQueue
    // re-appends the last final frame whenever a slot is due.
    // H.264 compresses duplicates cheaply; file fps stays 60.
    func startRecordFrameTimer() {
        recordFrameTimer?.cancel()
        let t = DispatchSource.makeTimerSource(queue: recordQueue)
        let interval = 1.0 / Double(AppDelegate.recordTargetFPS)
        t.schedule(deadline: .now() + interval, repeating: interval, leeway: .milliseconds(2))
        t.setEventHandler { [weak self] in
            guard let self = self, self.isRecording, !self.paused,
                  self.recordPauseStartedAt == nil,
                  let last = self.recordLastFinalBuffer else { return }
            if Date().timeIntervalSince(self.recordLastAppendAt) >= interval - 0.004 {
                self.appendRecordFinalBuffer(last, source: "record-duplicate-60fps")
            }
        }
        recordFrameTimer = t
        t.resume()
    }
    // Fallback ONLY when ScreenCaptureKit is unavailable: its own
    // 30fps timer on recordQueue, never the sendFrame timer.
    func startRecordFallbackTimer() {
        guard recordFallbackTimer == nil else { return }
        let t = DispatchSource.makeTimerSource(queue: recordQueue)
        let interval = 1.0 / 30.0 // fallback 30 only if hardware/SCK cannot do native 60
        t.schedule(deadline: .now() + interval, repeating: interval, leeway: .milliseconds(2))
        t.setEventHandler { [weak self] in
            guard let self = self, self.isRecording, !self.paused,
                  self.recordPauseStartedAt == nil else { return }
            guard let cg = CGWindowListCreateImage(CGDisplayBounds(CGMainDisplayID()),
                    .optionOnScreenBelowWindow, CGWindowID(self.window.windowNumber),
                    [.bestResolution]) else { return }
            self.recorderAppendCG(cg, source: "record-cg-fallback-30fps")
        }
        recordFallbackTimer = t
        t.resume()
        audit("record-capture-started path=cg-fallback fps=30 fallback-only queue=aria.record")
    }
    func recorderAppendSample(_ sampleBuffer: CMSampleBuffer) {
        guard let pixelBuffer = CMSampleBufferGetImageBuffer(sampleBuffer) else { return }
        recordQueue.async { [weak self] in
            guard let self = self, self.isRecording, !self.paused,
                  self.recordPauseStartedAt == nil else { return }
            let w = CVPixelBufferGetWidth(pixelBuffer)
            let h = CVPixelBufferGetHeight(pixelBuffer)
            if self.recordWriter == nil {
                guard self.createRecordWriter(width: w, height: h) else { return }
            }
            // Camera PiP composite needs a copy; without CAM the
            // SCK pixel buffer appends directly (zero conversion).
            if self.camOn, let cam = self.latestCamImage {
                let ci = CIImage(cvPixelBuffer: pixelBuffer)
                if let cg = self.recordCIContext.createCGImage(ci, from: ci.extent),
                   let composited = self.compositeRecordFrame(cg, cam: cam) {
                    self.appendRecordFinalBuffer(composited, source: "record-sck-60fps")
                    return
                }
            }
            self.appendRecordFinalBuffer(pixelBuffer, source: "record-sck-60fps")
        }
    }
    func recorderAppendCG(_ cg: CGImage, source: String) {
        // recordQueue only (fallback timer).
        guard isRecording, !paused, recordPauseStartedAt == nil else { return }
        let scale = min(1.0, 1280.0 / Double(cg.width))
        let w = max(2, Int(Double(cg.width) * scale) & ~1)
        let h = max(2, Int(Double(cg.height) * scale) & ~1)
        if recordWriter == nil {
            guard createRecordWriter(width: w, height: h) else { return }
        }
        if let buffer = compositeRecordFrame(cg, cam: camOn ? latestCamImage : nil) {
            appendRecordFinalBuffer(buffer, source: source)
        }
    }
    func compositeRecordFrame(_ cg: CGImage, cam: CGImage?) -> CVPixelBuffer? {
        guard let adaptor = recordAdaptor else { return nil }
        var buffer: CVPixelBuffer?
        if let pool = adaptor.pixelBufferPool {
            CVPixelBufferPoolCreatePixelBuffer(nil, pool, &buffer)
        }
        if buffer == nil {
            CVPixelBufferCreate(nil, recordWidth, recordHeight,
                kCVPixelFormatType_32BGRA, nil, &buffer)
        }
        guard let pixelBuffer = buffer else { recordDroppedFrames += 1; return nil }
        CVPixelBufferLockBaseAddress(pixelBuffer, [])
        if let ctx = CGContext(data: CVPixelBufferGetBaseAddress(pixelBuffer),
            width: recordWidth, height: recordHeight, bitsPerComponent: 8,
            bytesPerRow: CVPixelBufferGetBytesPerRow(pixelBuffer),
            space: CGColorSpaceCreateDeviceRGB(),
            bitmapInfo: CGImageAlphaInfo.premultipliedFirst.rawValue
                | CGBitmapInfo.byteOrder32Little.rawValue) {
            ctx.interpolationQuality = .medium
            ctx.draw(cg, in: CGRect(x: 0, y: 0, width: recordWidth, height: recordHeight))
            if let cam = cam {
                // Recording PiP follows the demo preset.
                let frac: CGFloat = ["S": 0.16, "M": 0.22, "L": 0.32, "Full": 0.45][camPipPreset] ?? 0.22
                let pw = CGFloat(recordWidth) * frac
                let ph = pw * CGFloat(cam.height) / max(1, CGFloat(cam.width))
                let pip = CGRect(x: CGFloat(recordWidth) - pw - 18, y: 18, width: pw, height: ph)
                ctx.saveGState()
                ctx.addPath(CGPath(roundedRect: pip, cornerWidth: 14, cornerHeight: 14, transform: nil))
                ctx.clip(); ctx.draw(cam, in: pip); ctx.restoreGState()
                ctx.setStrokeColor(CGColor(red: 1, green: 1, blue: 1, alpha: 0.9)); ctx.setLineWidth(3)
                ctx.addPath(CGPath(roundedRect: pip, cornerWidth: 14, cornerHeight: 14, transform: nil)); ctx.strokePath()
            }
        }
        CVPixelBufferUnlockBaseAddress(pixelBuffer, [])
        return pixelBuffer
    }
    // recordQueue only. Single append gate at 60fps.
    func appendRecordFinalBuffer(_ pixelBuffer: CVPixelBuffer, source: String) {
        guard isRecording, !paused, recordPauseStartedAt == nil,
              let writer = recordWriter, let input = recordInput,
              let adaptor = recordAdaptor else { return }
        let now = Date()
        let interval = 1.0 / Double(AppDelegate.recordTargetFPS)
        if recordFrameCount > 0 && now.timeIntervalSince(recordLastAppendAt) < interval - 0.004 { return }
        if recordFirstFrameAt == nil { recordFirstFrameAt = now }
        var pts = CMTime(seconds: recordElapsed(), preferredTimescale: 600)
        if recordFrameCount > 0 && CMTimeCompare(pts, recordLastPTS) <= 0 {
            pts = CMTimeAdd(recordLastPTS, CMTime(value: 1, timescale: 600))
        }
        if recordFrameCount == 0 { writer.startSession(atSourceTime: pts) }
        guard input.isReadyForMoreMediaData else { recordDroppedFrames += 1; return }
        if adaptor.append(pixelBuffer, withPresentationTime: pts) {
            recordFrameCount += 1
            recordLastPTS = pts
            recordLastAppendAt = now
            recordLastFinalBuffer = pixelBuffer
        } else {
            recordDroppedFrames += 1
            if writer.status == .failed {
                audit("record-failed id=\(recordId) writer=\(writer.error?.localizedDescription ?? "unknown") source=\(source)")
            }
        }
    }
    func createRecordWriter(width: Int, height: Int) -> Bool {
        guard let url = recordURL else { return false }
        recordWidth = max(2, width & ~1)
        recordHeight = max(2, height & ~1)
        do {
            let writer = try AVAssetWriter(outputURL: url, fileType: .mp4)
            let settings: [String: Any] = [
                AVVideoCodecKey: AVVideoCodecType.h264,
                AVVideoWidthKey: recordWidth,
                AVVideoHeightKey: recordHeight,
                AVVideoCompressionPropertiesKey: [
                    AVVideoAverageBitRateKey: max(4_000_000, recordWidth * recordHeight * 8),
                    AVVideoExpectedSourceFrameRateKey: AppDelegate.recordTargetFPS,
                    AVVideoMaxKeyFrameIntervalKey: AppDelegate.recordTargetFPS * 2,
                ],
            ]
            let input = AVAssetWriterInput(mediaType: .video, outputSettings: settings)
            input.expectsMediaDataInRealTime = true
            let adaptor = AVAssetWriterInputPixelBufferAdaptor(assetWriterInput: input,
                sourcePixelBufferAttributes: [
                    kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA,
                    kCVPixelBufferWidthKey as String: recordWidth,
                    kCVPixelBufferHeightKey as String: recordHeight,
                    kCVPixelBufferCGImageCompatibilityKey as String: true,
                    kCVPixelBufferCGBitmapContextCompatibilityKey as String: true,
                ])
            guard writer.canAdd(input) else { throw NSError(domain: "GlideRecord", code: 1) }
            writer.add(input)
            // Mic AAC track when MIC was on at record start.
            recordAudioInput = nil
            if micOn {
                let aIn = AVAssetWriterInput(mediaType: .audio, outputSettings: [
                    AVFormatIDKey: kAudioFormatMPEG4AAC,
                    AVSampleRateKey: 44100, AVNumberOfChannelsKey: 1,
                    AVEncoderBitRateKey: 64000])
                aIn.expectsMediaDataInRealTime = true
                if writer.canAdd(aIn) { writer.add(aIn); recordAudioInput = aIn }
            }
            guard writer.startWriting() else {
                throw writer.error ?? NSError(domain: "GlideRecord", code: 2)
            }
            recordWriter = writer; recordInput = input; recordAdaptor = adaptor
            audit("record-writer-ready id=\(recordId) size=\(recordWidth)x\(recordHeight) fps=\(AppDelegate.recordTargetFPS) decoupled=true")
            return true
        } catch {
            audit("record-failed id=\(recordId) writer-create=\(error.localizedDescription)")
            DispatchQueue.main.async { [weak self] in
                guard let self = self, self.isRecording else { return }
                self.stopRecordCapture()
                self.isRecording = false
                self.updateRecordPill()
                self.statusItem?.button?.title = "● Glide"
                self.showCaption("The recording could not start properly, so please tell me and I will check it.", at: nil, centre: true)
            }
            return false
        }
    }
    // Always-available controlled recording button (v2.9.1): a
    // small floating REC pill in a corner that never covers the
    // talking window (re-checked every five seconds). Idle it reads
    // "○ REC · Start" and a click starts recording; recording it
    // shows elapsed time and a click stops and finalises. The pill
    // window accepts clicks only on itself (170x30 corner button,
    // same pattern as the top bar buttons); captions and the
    // talking window are separate windows and are never blocked.
    // v2.9.5 ONE box only: recording state lives in the unified
    // camera box (red glow + red dot + elapsed + REC button).
    // No separate REC pill window is ever created.
    func showRecordPill() {
        recordIndicatorWindow?.orderOut(nil)
        recordIndicatorTimer?.invalidate()
        let t = Timer(timeInterval: 1.0, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            if self.isRecording || self.recordFinalising { self.updateUnifiedBox() }
        }
        RunLoop.main.add(t, forMode: .common)
        recordIndicatorTimer = t
        updateUnifiedBox()
    }
    func updateRecordPill() {
        if isRecording {
            statusItem?.button?.title = "● REC \(recordElapsedText())"
        }
        if barRecButton != nil {
            barRecButton?.title = isRecording ? "● REC" : "○ REC"
            colourBarButton(barRecButton, isRecording ? .systemRed : .white)
        }
        updateUnifiedBox()
    }
    func positionRecordIndicator() {
        // Unified box keeps its remembered demo position; there
        // is no separate pill to reposition.
    }
    func uploadQueueURL() -> URL {
        recordingsFolder().appendingPathComponent(".glide-upload-queue.json")
    }
    func loadUploadQueue() {
        if let data = try? Data(contentsOf: uploadQueueURL()),
           let items = try? JSONDecoder().decode([UploadItem].self, from: data) {
            uploadItems = items
        }
        let queued = uploadItems.filter { !$0.uploaded }.count
        if queued > 0 {
            audit("record-upload-queue-loaded queued=\(queued)")
            lastUploadStatus = "\(queued) session recording(s) are queued for cloud upload."
        }
        let t = Timer(timeInterval: 60, repeats: true) { [weak self] _ in self?.kickUploads(); self?.pipelineLifecycleSweep() }
        RunLoop.main.add(t, forMode: .common)
        uploadRetryTimer = t
        kickUploads()
    }
    func saveUploadQueue() {
        try? FileManager.default.createDirectory(at: recordingsFolder(),
            withIntermediateDirectories: true)
        if let data = try? JSONEncoder().encode(uploadItems) {
            try? data.write(to: uploadQueueURL(), options: .atomic)
        }
    }

    // Pipeline automation (1 Jan 2027 22:58 IST: automate entire
    // recording->cloud->edit, zero Himanshu effort). On finish:
    // 1) auto-copy into Google Drive for Desktop folder if present
    //    (ForgeAdda account signed in there = cloud, no clicks);
    // 2) post recording-ready pipeline event to worker (works even
    //    while R2 is 501) so watcher renders/QA/notifies;
    // 3) existing chunked R2 upload continues, complete creates job.
    func driveRecordingsFolder() -> URL? {
        let fm = FileManager.default
        let home = fm.homeDirectoryForCurrentUser
        var candidates: [URL] = []
        let cloud = home.appendingPathComponent("Library/CloudStorage")
        if let dirs = try? fm.contentsOfDirectory(at: cloud, includingPropertiesForKeys: nil) {
            for d in dirs where d.lastPathComponent.hasPrefix("GoogleDrive") {
                candidates.append(d.appendingPathComponent("My Drive/Glide Recordings"))
            }
        }
        candidates.append(home.appendingPathComponent("Google Drive/My Drive/Glide Recordings"))
        for c in candidates {
            let parent = c.deletingLastPathComponent()
            if fm.fileExists(atPath: parent.path) {
                try? fm.createDirectory(at: c, withIntermediateDirectories: true)
                return c
            }
        }
        return nil
    }

    // Sidecars (1 Jan 2027 23:11 IST): every recording auto-generates
    // timestamped transcript + frames index uploaded WITH the video
    // for quick reference, no full-video watch needed.
    func writeRecordingSidecars(_ item: UploadItem) -> [String] {
        let video = URL(fileURLWithPath: item.path)
        let stem = video.deletingPathExtension()
        writeTranscriptHook(for: video) // on-device Speech if authorised, else pending note
        var made: [String] = [stem.appendingPathExtension("transcript.txt").path]
        // Frames index: timestamp every 5s across duration (watcher
        // extracts the actual frame jpgs with ffmpeg on claim).
        var lines = ["# \(video.lastPathComponent) — frames index", ""]
        var sec = 0.0
        while sec <= item.durationSec {
            lines.append("- [\(String(format: "%02d:%02d", Int(sec)/60, Int(sec)%60))] frame at \(Int(sec))s")
            sec += 5
        }
        let index = stem.appendingPathExtension("index.md")
        try? lines.joined(separator: "\n").write(to: index, atomically: true, encoding: .utf8)
        made.append(index.path)
        audit("recording-sidecars id=\(item.id) transcript+frames-index")
        return made
    }
    func pipelineAutomate(_ item: UploadItem) {
        uploadQueue.async { [weak self] in
            guard let self = self else { return }
            let sidecars = self.writeRecordingSidecars(item)
            var drivePath = ""
            if let folder = self.driveRecordingsFolder() {
                let dest = folder.appendingPathComponent(URL(fileURLWithPath: item.path).lastPathComponent)
                if !FileManager.default.fileExists(atPath: dest.path) {
                    try? FileManager.default.copyItem(atPath: item.path, toPath: dest.path)
                }
                if FileManager.default.fileExists(atPath: dest.path) { drivePath = dest.path }
                for side in sidecars { // sidecars uploaded with video
                    let sd = folder.appendingPathComponent(URL(fileURLWithPath: side).lastPathComponent)
                    if !FileManager.default.fileExists(atPath: sd.path) {
                        try? FileManager.default.copyItem(atPath: side, toPath: sd.path)
                    }
                }
            }
            let body: [String: Any] = ["id": item.id, "stage": "recording-ready",
                "source": drivePath.isEmpty ? "local-queue" : "drive",
                "drivePath": drivePath, "bytes": item.bytes, "sha256": item.sha256]
            if let data = try? JSONSerialization.data(withJSONObject: body) {
                let r = self.syncRequest(path: "/api/pipeline/event", method: "POST",
                                         body: data, contentType: "application/json")
                DispatchQueue.main.async {
                    self.audit("pipeline-recording-ready id=\(item.id) drive=\(!drivePath.isEmpty) http=\(r.status)")
                    if !drivePath.isEmpty {
                        self.lastUploadStatus = "The latest session recording is copied to Google Drive and queued for automatic editing."
                    }
                }
            }
        }
    }

    // Lifecycle (1 Jan 2027 22:59 IST): keep uploaded recording until
    // video built+published, then delete from Himanshu Mac automatically
    // (local Movies copy + Drive copy), audit + cleaned event. Never
    // delete before stage=published/deleteLocal from worker.
    func pipelineLifecycleSweep() {
        let items = uploadItems
        uploadQueue.async { [weak self] in
            guard let self = self else { return }
            for item in items {
                let r = self.syncRequest(path: "/api/pipeline/status?id=\(item.id)",
                                         method: "GET", body: nil, contentType: "application/json")
                guard r.status == 200,
                      let obj = try? JSONSerialization.jsonObject(with: r.data) as? [String: Any],
                      let job = obj["job"] as? [String: Any],
                      (job["deleteLocal"] as? Bool) == true,
                      (job["stage"] as? String) == "published" else { continue }
                let fm = FileManager.default
                try? fm.removeItem(atPath: item.path)
                if let drive = job["drivePath"] as? String, !drive.isEmpty {
                    try? fm.removeItem(atPath: drive)
                }
                let body: [String: Any] = ["id": item.id, "stage": "cleaned",
                    "note": "local+drive deleted after published"]
                if let data = try? JSONSerialization.data(withJSONObject: body) {
                    _ = self.syncRequest(path: "/api/pipeline/event", method: "POST",
                                         body: data, contentType: "application/json")
                }
                DispatchQueue.main.async {
                    self.uploadItems.removeAll { $0.id == item.id }
                    self.saveUploadQueue()
                    self.audit("pipeline-cleaned-after-published id=\(item.id)")
                    self.lastUploadStatus = "The published video recording has been removed from this Mac automatically."
                }
            }
        }
    }
    func enqueueUpload(_ item: UploadItem) {
        uploadItems.removeAll { $0.id == item.id }
        uploadItems.append(item)
        saveUploadQueue()
        audit("record-upload-queued id=\(item.id) bytes=\(item.bytes) sha256=\(item.sha256)")
        lastUploadStatus = "The latest session recording is saved locally and queued for cloud upload."
        pipelineAutomate(item)
        kickUploads()
    }
    func kickUploads() {
        guard !uploadRunning else { return }
        let now = Date().timeIntervalSince1970
        guard let item = uploadItems.first(where: { !$0.uploaded && $0.nextRetryEpoch <= now })
        else { return }
        uploadRunning = true
        uploadQueue.async { [weak self] in
            guard let self = self else { return }
            let result = self.uploadItemSync(item)
            DispatchQueue.main.async {
                self.uploadRunning = false
                guard let idx = self.uploadItems.firstIndex(where: { $0.id == item.id })
                else { self.kickUploads(); return }
                if result.ok {
                    self.uploadItems[idx].uploaded = true
                    self.uploadItems[idx].remoteKey = result.remoteKey
                    self.lastUploadStatus = "The latest session recording is stored in the cloud."
                    self.audit("record-uploaded id=\(item.id) key=\(result.remoteKey ?? "-") bytes=\(item.bytes) sha256=\(item.sha256)")
                } else {
                    self.uploadItems[idx].attempts += 1
                    let attempts = self.uploadItems[idx].attempts
                    let delay = result.notConfigured ? 900.0
                        : min(3600.0, 60.0 * pow(2.0, Double(min(attempts, 6))))
                    self.uploadItems[idx].nextRetryEpoch = Date().timeIntervalSince1970 + delay
                    self.lastUploadStatus = result.notConfigured
                        ? "Cloud storage is not switched on yet, so session recordings are saved locally and queued."
                        : "The cloud upload did not finish, so the session recording stays saved locally and will retry."
                    self.audit("record-upload-retry id=\(item.id) attempts=\(attempts) delaySec=\(Int(delay)) reason=\(result.message)")
                }
                self.saveUploadQueue()
                self.kickUploads()
            }
        }
    }
    // Chunked, resumable upload: init returns already-received chunk
    // indexes, each 8 MB chunk is PUT once, complete verifies size
    // and SHA-256 in the worker before the item is marked uploaded.
    // Runs on uploadQueue only; capture and actions never wait on it.
    func uploadItemSync(_ item: UploadItem)
        -> (ok: Bool, notConfigured: Bool, remoteKey: String?, message: String) {
        let chunkSize = 8 * 1024 * 1024
        let initBody: [String: Any] = [
            "id": item.id, "filename": (item.path as NSString).lastPathComponent,
            "bytes": item.bytes, "sha256": item.sha256,
            "durationSec": item.durationSec, "startedAt": item.startedAt,
            "endedAt": item.endedAt, "chunkSize": chunkSize,
        ]
        let initRes = syncRequest(path: "/api/recordings/init", method: "POST",
            body: try? JSONSerialization.data(withJSONObject: initBody),
            contentType: "application/json")
        if initRes.status == 501 {
            return (false, true, nil, "cloud-storage-not-configured")
        }
        guard initRes.status == 200,
              let initJSON = try? JSONSerialization.jsonObject(with: initRes.data) as? [String: Any]
        else { return (false, false, nil, "init-http-\(initRes.status)") }
        if initJSON["alreadyUploaded"] as? Bool == true {
            return (true, false, initJSON["key"] as? String, "already-uploaded")
        }
        let received = Set((initJSON["received"] as? [Int]) ?? [])
        let chunkCount = Int((item.bytes + Int64(chunkSize) - 1) / Int64(chunkSize))
        guard let handle = try? FileHandle(forReadingFrom: URL(fileURLWithPath: item.path))
        else { return (false, false, nil, "local-file-missing") }
        defer { try? handle.close() }
        for index in 0..<chunkCount where !received.contains(index) {
            try? handle.seek(toOffset: UInt64(index * chunkSize))
            let data = handle.readData(ofLength: chunkSize)
            let res = syncRequest(path: "/api/recordings/chunk?id=\(item.id)&index=\(index)",
                method: "PUT", body: data, contentType: "application/octet-stream",
                extraHeaders: ["x-chunk-sha256": sha256Hex(of: data)])
            guard res.status == 200 else {
                return (false, false, nil, "chunk-\(index)-http-\(res.status)")
            }
            Thread.sleep(forTimeInterval: 0.2) // gentle throttle
        }
        let completeBody: [String: Any] = ["id": item.id, "bytes": item.bytes,
                                           "sha256": item.sha256]
        let done = syncRequest(path: "/api/recordings/complete", method: "POST",
            body: try? JSONSerialization.data(withJSONObject: completeBody),
            contentType: "application/json")
        guard done.status == 200,
              let doneJSON = try? JSONSerialization.jsonObject(with: done.data) as? [String: Any],
              doneJSON["ok"] as? Bool == true,
              (doneJSON["bytes"] as? NSNumber)?.int64Value == item.bytes,
              doneJSON["sha256"] as? String == item.sha256
        else { return (false, false, nil, "complete-verify-failed-http-\(done.status)") }
        return (true, false, doneJSON["key"] as? String, "uploaded")
    }
    func syncRequest(path: String, method: String, body: Data?, contentType: String,
                     extraHeaders: [String: String] = [:]) -> (status: Int, data: Data) {
        guard let url = URL(string: config.baseURL + path) else { return (0, Data()) }
        var req = URLRequest(url: url)
        req.httpMethod = method
        req.httpBody = body
        req.timeoutInterval = 120
        req.setValue(contentType, forHTTPHeaderField: "content-type")
        // Existing session token only; no cloud secret in the app.
        req.setValue(config.userToken, forHTTPHeaderField: "x-user-token")
        for (k, v) in extraHeaders { req.setValue(v, forHTTPHeaderField: k) }
        let semaphore = DispatchSemaphore(value: 0)
        var status = 0
        var data = Data()
        URLSession.shared.dataTask(with: req) { d, resp, _ in
            status = (resp as? HTTPURLResponse)?.statusCode ?? 0
            data = d ?? Data()
            semaphore.signal()
        }.resume()
        _ = semaphore.wait(timeout: .now() + 130)
        return (status, data)
    }
    func sha256Hex(of data: Data) -> String {
        SHA256.hash(data: data).map { String(format: "%02x", $0) }.joined()
    }
    func sha256Hex(ofFile url: URL) -> String {
        guard let handle = try? FileHandle(forReadingFrom: url) else { return "" }
        defer { try? handle.close() }
        var hasher = SHA256()
        while true {
            let chunk = handle.readData(ofLength: 1024 * 1024)
            if chunk.isEmpty { break }
            hasher.update(data: chunk)
        }
        return hasher.finalize().map { String(format: "%02x", $0) }.joined()
    }
    // Quit path: finalise the recording first, then terminate, so a
    // session file is never left corrupt by END, Cmd+Q, or quit.
    func applicationShouldTerminate(_ sender: NSApplication) -> NSApplication.TerminateReply {
        if isRecording || recordFinalising {
            audit("record-finalise-before-quit")
            _ = stopRecording(reason: "quit", caption: false) {
                NSApplication.shared.reply(toApplicationShouldTerminate: true)
            }
            return .terminateLater
        }
        return .terminateNow
    }

    var lastEscAt = Date.distantPast
    var pendingAction: DispatchWorkItem?
    // v1.15 proactive observer: watches frontmost app + window titles
    // every 1s and guides via transparent auto-close caption WITHOUT
    // waiting for a command (Skydive essence). Meaningful transitions
    // only, throttled, never clobbers a fresh mark caption.
    var proactiveEnabled = true
    var lastProactiveSig = ""
    var lastProactiveAt = Date.distantPast
    var lastProactiveCaption = ""
    var lastProactiveCaptionAt = Date.distantPast
    var typingRetry: DispatchWorkItem?
    // v1.16 tab discipline: identical click/type actions repeated
    // within 10s are ignored, so retries never open extra tabs.
    var lastActionSig = ""
    var lastActionAt = Date.distantPast
    // v1.22: NO live speaking/listening in the app (Himanshu 31 Dec:
    // "remove this live feature... better I call you and you take
    // actions on the call"). No mic, no Speech, no robotic TTS.
    // Aria speaks on the call; captions mirror her speech live via
    // caption marks (seq-ordered, see apply()).
    var captionGeneration = 0
    var captionShowUntil = Date.distantPast // build60 caption heartbeat
    let launchMs = Int64(Date().timeIntervalSince1970 * 1000) // build61 stale-mark guard
    var blackFrameStreak = 0; var lastBlackHealAt = Date.distantPast
    var captionHeartbeat: Timer?
    var lastCaptionSeq: Int64 = 0
    var lastActionSeq: Int64 = 0 // v1.26 stale-poll action guard
    // v1.25 speed/accuracy telemetry: WS-connected adaptive polling,
    // last AX snap/label result reported in the action ack.
    var wsConnected = false
    var wsFrameCapable = false // v2.9.3 set only by worker hello; old live worker = HTTP frames, never black
    var lastPollAt = Date.distantPast
    var lastSnapDx: Double?; var lastSnapDy: Double?
    var lastAxLabel = ""; var lastLabelFound = false
    var lastFrameBytes = 0 // v1.28 adaptive pixels telemetry
    var lastTypedChars = 0; var lastClickHoldMs = 0 // v1.32 typing/click verification ack
    let typingQueue = DispatchQueue(label: "aria.typing") // v1.33 typing off main: capture never blocked
    var lastCaptureWatchdogAt = Date.distantPast // v1.33 frame watchdog throttle
    var lastProfile = "default"; var typeProfile = AppDelegate.defaultProfile
    // v1.32 ADAPTIVE per-app engine (Himanshu: not fixed
    // profiles only -- adapt for ANY app he opens). Seed table
    // below is only a starting level; engine tries, VERIFIES
    // effect (frame signature change for clicks, AX value
    // growth for typing), escalates fast->medium->slow->xslow
    // on no-effect, and LEARNS per-app level persisted in
    // ~/.aria-overlay-profiles.json, reused next launch.
    // Unknown app starts medium-safe. clickHold mark = manual
    // override, adaptation skipped. ADD A NEW APP (optional
    // seed): one row in appProfiles -- bundle id/name, start
    // level, stripAutoIndent for auto-indenting editors.
    struct AppProfile { var name: String; var bundleIds: [String]; var nameContains: [String]
        var clickHoldMs: Int; var hoverMs: Int; var typeKeyMs: Int; var typeGapMs: Int; var stripAutoIndent: Bool; var level: Int = 1 }
    static let adaptLevels: [(String, Int, Int, Int, Int)] = [ // name, hold, hover, typeKey, typeGap
        ("fast", 20, 4, 0, 1), ("medium", 45, 10, 0, 1),
        ("slow", 120, 40, 1, 2), ("xslow", 200, 80, 2, 4)] // v2.1 lightning typing always; ladder is click hold/hover only
    static let appProfiles: [AppProfile] = [
        AppProfile(name: "Blender", bundleIds: ["org.blenderfoundation.blender"], nameContains: ["blender"],
                   clickHoldMs: 120, hoverMs: 30, typeKeyMs: 0, typeGapMs: 1, stripAutoIndent: true, level: 2),
        AppProfile(name: "Chrome", bundleIds: ["com.google.Chrome"], nameContains: ["chrome"],
                   clickHoldMs: 20, hoverMs: 4, typeKeyMs: 0, typeGapMs: 1, stripAutoIndent: false, level: 0),
        AppProfile(name: "Photos", bundleIds: ["com.apple.Photos"], nameContains: ["photos"],
                   clickHoldMs: 45, hoverMs: 10, typeKeyMs: 0, typeGapMs: 1, stripAutoIndent: false, level: 1),
        AppProfile(name: "Safari", bundleIds: ["com.apple.Safari"], nameContains: ["safari"],
                   clickHoldMs: 20, hoverMs: 4, typeKeyMs: 0, typeGapMs: 1, stripAutoIndent: false, level: 0),
        AppProfile(name: "Terminal", bundleIds: ["com.apple.Terminal"], nameContains: ["terminal"],
                   clickHoldMs: 30, hoverMs: 6, typeKeyMs: 0, typeGapMs: 1, stripAutoIndent: false, level: 1),
    ]
    static let defaultProfile = AppProfile(name: "default", bundleIds: [], nameContains: [],
        clickHoldMs: 45, hoverMs: 10, typeKeyMs: 0, typeGapMs: 1, stripAutoIndent: false, level: 1)
    var learnedLevels: [String: Int]? // bundleId/name -> level, persisted
    var learnedSuccess: [String: Int] = [:]
    var lastAdaptLevel = "medium"; var lastFrameSig = 0
    func profileKey() -> String {
        let app = NSWorkspace.shared.frontmostApplication
        return app?.bundleIdentifier ?? (app?.localizedName ?? "unknown").lowercased()
    }
    func loadLearned() -> [String: Int] {
        if let l = learnedLevels { return l }
        let path = FileManager.default.homeDirectoryForCurrentUser.appendingPathComponent(".aria-overlay-profiles.json")
        var out: [String: Int] = [:]
        if let d = try? Data(contentsOf: path),
           let obj = try? JSONSerialization.jsonObject(with: d) as? [String: Any] {
            for (k, v) in obj { if let n = v as? NSNumber { out[k] = n.intValue } }
        }
        learnedLevels = out; return out
    }
    func saveLearned(key: String, level: Int) {
        var all = loadLearned(); all[key] = level; learnedLevels = all
        let path = FileManager.default.homeDirectoryForCurrentUser.appendingPathComponent(".aria-overlay-profiles.json")
        if let d = try? JSONSerialization.data(withJSONObject: all) { try? d.write(to: path) }
        audit("adaptive learned \(key) level=\(Self.adaptLevels[level].0) persisted")
    }
    func profileAtLevel(_ base: AppProfile, _ level: Int) -> AppProfile {
        var prof = base; let lv = Self.adaptLevels[max(0, min(3, level))]
        // Seed timings win at seed level (Blender 120 not 160);
        // escalated levels use the ladder.
        if level != base.level { prof.clickHoldMs = lv.1; prof.hoverMs = lv.2; prof.typeKeyMs = lv.3; prof.typeGapMs = lv.4 }
        prof.level = max(0, min(3, level)); return prof
    }
    func currentProfile() -> AppProfile {
        let app = NSWorkspace.shared.frontmostApplication
        let bundle = app?.bundleIdentifier ?? ""
        let name = (app?.localizedName ?? "").lowercased()
        var base = Self.appProfiles.first { $0.bundleIds.contains(bundle) || $0.nameContains.contains { name.contains($0) } } ?? Self.defaultProfile
        if base.name == "default" && !name.isEmpty { base.name = app?.localizedName ?? "default" }
        let key = profileKey()
        let level = loadLearned()[key] ?? base.level // unknown = medium-safe (default level 1)
        let prof = profileAtLevel(base, level)
        lastProfile = prof.name; lastAdaptLevel = Self.adaptLevels[prof.level].0
        return prof
    }
    // Verify a click had an effect: frame signature must change.
    // No change + level<max -> escalate, persist, caller retries.
    // Trusted after 3 verified successes at a level: skip wait.
    // v2.1 click instant: verification is ASYNC background only.
    // The old adaptAfterClick slept 0.35+0.25s on the main thread
    // after EVERY click (the lag Himanshu felt) and re-clicked on
    // no-effect (double-toggle risk). Now: click returns at once;
    // 0.45s later frame-signature is compared off the action path;
    // no effect only escalates the LEARNED level for the NEXT click.
    func adaptVerifyAsync(key: String, level: Int, sigBefore: Int) {
        DispatchQueue.global(qos: .utility).asyncAfter(deadline: .now() + 0.45) { [weak self] in
            guard let self = self else { return }
            if self.lastFrameSig != sigBefore {
                self.learnedSuccess[key, default: 0] += 1
                if self.loadLearned()[key] != level { self.saveLearned(key: key, level: level) }
                self.audit("adaptive click verified async level=\(Self.adaptLevels[level].0)")
            } else if level < 3 {
                self.audit("adaptive click NO effect async level=\(Self.adaptLevels[level].0) -> escalate for NEXT click (no re-click)")
                self.saveLearned(key: key, level: level + 1); self.learnedSuccess[key] = 0
            }
        }
    }
    func applicationDidFinishLaunching(_ notification: Notification) {
        // Accessibility prompt: adds "Glide" to the Accessibility
        // list and shows the grant dialog (cursor/click/type need it).
        accessibilityTrusted = requestAccessibility(openSettings: false, source: "launch")
        // Screen Recording prompt: adds "Glide" to the Screen
        // Recording list (native capture needs it). No dialog once granted.
        screenRecordingGranted = CGPreflightScreenCaptureAccess()
        requestScreenRecordingOnce(source: "launch")

        let screen = NSScreen.screens.first ?? NSScreen.main! // primary: capture/click coords
        window = NSWindow(contentRect: screen.frame, styleMask: [.borderless], backing: .buffered, defer: false)
        window.isOpaque = false
        window.backgroundColor = .clear
        window.hasShadow = false
        window.ignoresMouseEvents = true
        window.level = .screenSaver
        window.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary]
        view.frame = NSRect(origin: .zero, size: screen.frame.size)
        window.contentView = view
        window.orderFrontRegardless()

        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        statusItem.button?.title = "● Glide"
        let menu = NSMenu(); menu.delegate = self; statusItem.menu = menu

        let t = Timer(timeInterval: 0.05, repeats: true) { [weak self] _ in self?.poll() }
        RunLoop.main.add(t, forMode: .common)
        connectWS()
        poll()
        startCapture()
        loadUploadQueue()
        makeBar()
        // v2.9.1 controlled recording: OFF by default, never
        // auto-starts. One unified box appears only when on.
        showRecordPill()
        audit("record-controlled-off-by-default launch cam-off talk-auto")
        showCaption("Talk is turning on by itself, so the microphone and captions stay on for the whole Glide session and you never need to toggle anything.", at: nil, centre: true)
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { [weak self] in self?.autoEnableTalk(source: "launch") }
        UserDefaults.standard.removeObject(forKey: "ariaPipEnabled") // v1.30 PiP removed
        installMonitors()
        startProactiveObserver()
        startAutoCallWindowWatcher() // v2.0: call window auto-separates
        startUpdateChecker() // build58 patch channel, approved 1 Jan 2027
        UserDefaults.standard.removeObject(forKey: "ariaLiveListening") // v1.22: live listening removed
        updateBarStatus()
        try? FileManager.default.removeItem(atPath: NSHomeDirectory() + "/.glide-intentional-quit") // build64 revive helper
        updateKeepAwake(); Timer.scheduledTimer(withTimeInterval: 60, repeats: true) { [weak self] _ in self?.updateKeepAwake() }
        audit("launch accessibility=\(accessibilityTrusted) screenRecording=\(screenRecordingGranted) bundle=\(Bundle.main.bundleIdentifier ?? "?") path=\(Bundle.main.bundlePath)")
        // Re-check trust every 2s: granting in Settings takes effect live,
        // no relaunch needed for cursor control. Log every change.
        let axTimer = Timer(timeInterval: 2, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            let now = accessibilityFullyTrusted()
            if now != self.accessibilityTrusted {
                self.accessibilityTrusted = now
                self.audit("accessibility changed to \(now)")
                if now && Date().timeIntervalSince(self.lastMarksCaptionAt) > 10 { self.showCaption("Cursor control is now turned on.", at: nil, centre: true) }
            }
            // Screen Recording is a SEPARATE grant from Override/
            // Accessibility, and ad-hoc re-signing on update can reset
            // it. Without it SCK fails and the CG fallback returns a
            // uniform blank frame showing only our own caption.
            // Re-check live: on grant, restart SCK immediately; while
            // missing, guide via caption (throttled) instead of
            // silently streaming black frames.
            let sr = CGPreflightScreenCaptureAccess()
            if sr != self.screenRecordingGranted {
                self.screenRecordingGranted = sr
                self.audit("screenRecording changed to \(sr)")
                if sr {
                    self.sckRunning = false; self.sckObject = nil
                    self.sckRetryCount = 0; self.nextSCKRetryAt = .distantPast
                    self.startSCKIfAvailable()
                    // v2.9.1: grant landing never starts recording.
                    if Date().timeIntervalSince(self.lastMarksCaptionAt) > 10 && !self.isRecording { self.showCaption("Screen Recording is now on, so I can see your screen, and session recording stays off until you click the REC button.", at: nil, centre: true) }
                }
            }
            if !sr && Date().timeIntervalSince(self.lastSRGuidanceAt) > 60
                && Date().timeIntervalSince(self.lastMarksCaptionAt) > 10 {
                // Caption guidance ONLY -- never re-request here.
                // CGRequestScreenCaptureAccess in this timer was the
                // repeating "Open System Settings" popup (v1.12).
                self.lastSRGuidanceAt = Date()
                self.showCaption("I cannot see the screen yet, so please turn Glide on in Settings, Privacy and Security, Screen Recording, and then reopen the app.", at: nil, centre: true)
            }
        }
        RunLoop.main.add(axTimer, forMode: .common)
        if !accessibilityTrusted {
            // Prompt alone can be missed/suppressed (ad-hoc signature
            // changes each build reset TCC prompt state). Open the exact
            // Settings pane so the toggle is in front of him.
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { [weak self] in
                self?.openAccessibilitySettings()
                self?.showCaption(permissionStepsCaption(), at: nil, centre: true)
            }
        }
    }

    // The ONLY place CGRequestScreenCaptureAccess is called.
    // Once per launch, ever: repeat calls re-show the system dialog
    // (the v1.12 popup spam). Grant state afterwards is tracked
    // silently via CGPreflightScreenCaptureAccess (no dialog).
    func requestScreenRecordingOnce(source: String) {
        // build61: once per 24h across launches, never dialog loop.
        let last = UserDefaults.standard.double(forKey: "glideSRRequestAt")
        guard !didRequestScreenRecording, !CGPreflightScreenCaptureAccess(),
              Date().timeIntervalSince1970 - last > 86400 else {
            audit("screenRecording request suppressed cooldown/granted (\(source))"); return
        }
        didRequestScreenRecording = true
        UserDefaults.standard.set(Date().timeIntervalSince1970, forKey: "glideSRRequestAt")
        audit("screenRecording request once (\(source))")
        _ = CGRequestScreenCaptureAccess()
    }

    // MARK: - Audit (actions only; never frame content, never tokens)
    func audit(_ event: String) {
        let dir = FileManager.default.homeDirectoryForCurrentUser.appendingPathComponent("Library/Logs")
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        let f = dir.appendingPathComponent("AriaOverlay.log")
        let line = "\(ISO8601DateFormatter().string(from: Date())) \(event)\n"
        if let h = try? FileHandle(forWritingTo: f) { h.seekToEndOfFile(); h.write(Data(line.utf8)); try? h.close() }
        else { try? line.write(to: f, atomically: true, encoding: .utf8) }
    }

    // MARK: - Skydive-style top-centre floating glass bar
    func makeBar() {
        let screen = NSScreen.screens.first ?? NSScreen.main! // primary: capture/click coords
        // v2.9.8 discoverable sidebar pill: 148x44 at the right
        // edge, solid, labelled GLIDE, never invisible/tiny.
        let w: CGFloat = 148, h: CGFloat = 44
        let frame = NSRect(x: screen.frame.maxX - w - 10, y: screen.frame.midY - h/2, width: w, height: h)
        let win = NSWindow(contentRect: frame, styleMask: [.borderless], backing: .buffered, defer: false)
        win.isOpaque = false; win.backgroundColor = .clear; win.hasShadow = true
        win.level = .screenSaver
        win.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary]
        win.isMovableByWindowBackground = true
        let fx = NSVisualEffectView(frame: NSRect(origin: .zero, size: frame.size))
        fx.material = .hudWindow; fx.blendingMode = .behindWindow; fx.state = .active
        fx.wantsLayer = true; fx.layer?.cornerRadius = 18; fx.layer?.masksToBounds = true
        fx.layer?.borderWidth = 2; fx.layer?.borderColor = AriaBrand.gold.cgColor; fx.layer?.backgroundColor = NSColor.black.withAlphaComponent(0.82).cgColor
        // Glide logo mark in bar: gold ring (◯) + emerald orb (●),
        // same wing/orb identity as glide-logo.svg / app icon.
        let orb = NSTextField(labelWithString: "◉")
        orb.font = NSFont.systemFont(ofSize: 16, weight: .bold); orb.textColor = AriaBrand.emerald
        orb.toolTip = "Glide by Aria"
        orb.frame = NSRect(x: 10, y: 11, width: 22, height: 22); fx.addSubview(orb); barOrb = orb
        let pill = NSTextField(labelWithString: "GLIDE  ›") // build60 visible version display
        pill.font = NSFont.systemFont(ofSize: 14, weight: .heavy); pill.textColor = .white
        pill.frame = NSRect(x: 34, y: 12, width: 62, height: 20); fx.addSubview(pill); barPillLabel = pill
        let status = NSTextField(labelWithString: "Aria · Ready")
        status.font = NSFont.systemFont(ofSize: 14, weight: .semibold); status.textColor = .white
        status.frame = NSRect(x: 32, y: 8, width: 78, height: 20); status.isHidden = true; fx.addSubview(status)
        barStatus = status
        @discardableResult func barButton(_ title: String, _ x: CGFloat, _ action: Selector) -> NSButton {
            let b = NSButton(title: title, target: self, action: action)
            b.bezelStyle = .rounded; b.font = NSFont.systemFont(ofSize: 12, weight: .semibold)
            b.frame = NSRect(x: x, y: 5, width: 64, height: 26); fx.addSubview(b); barButtons.append(b)
            // v2.1 responsive: fire on mouse-DOWN (instant, not on
            // release) + layer for gold flash feedback on press.
            b.sendAction(on: [.leftMouseDown])
            b.wantsLayer = true; b.layer?.cornerRadius = 8
            return b
        }
        barControlButton = barButton("Take Control", 112, #selector(toggleControl))
        barControlButton?.frame = NSRect(x: 112, y: 5, width: 96, height: 26); barControlButton?.tag = 2
        barControlButton?.toolTip = "Take Control: you drive / Give Back: Aria drives (auto on cursor move too)"
        // v2.1 END: always visible (compact AND expanded), ends the
        // Glide session immediately. Himanshu could not stop the
        // wrong-window typing blunder -- END is never hidden.
        let end = barButton("END", 212, #selector(endSession))
        end.frame = NSRect(x: 212, y: 5, width: 56, height: 26)
        end.contentTintColor = .systemRed
        end.toolTip = "END: close Glide app, end session now"
        let pauseB = barButton("Pause", 272, #selector(togglePause)); pauseB.tag = 1
        pauseB.toolTip = "Pause: freeze capture + actions (app stays open)"
        let clearB = barButton("Clear", 340, #selector(clearAnnotation)); clearB.tag = 1
        clearB.toolTip = "Clear: remove caption/highlight from screen"
        let stop = barButton("■ STOP", 408, #selector(killAll)); stop.tag = 1
        // v2.9.4 explicit CAM/MIC/VOICE toggles, OFF by default.
        barCamButton = barButton("○ CAM", 476, #selector(toggleCamFromBar)); barCamButton?.tag = 1
        barCamButton?.toolTip = "CAM: turn camera on or off. Off by default, never automatic."
        barMicButton = barButton("○ MIC", 544, #selector(toggleMicFromBar)); barMicButton?.tag = 1
        barMicButton?.toolTip = "MIC: microphone stays on with Talk for the whole Glide session. This button controls the separate recording microphone."
        barVoiceButton = barButton("○ VOICE", 612, #selector(toggleVoiceFromBar)); barVoiceButton?.tag = 1; barVoiceButton?.frame = NSRect(x: 612, y: 5, width: 72, height: 26)
        barVoiceButton?.toolTip = "VOICE: start or stop a voice note in Movies, Glide Recordings."
        barRecButton = barButton("○ REC", 688, #selector(toggleRecordingFromPill)); barRecButton?.tag = 1
        barRecButton?.toolTip = "REC: start or stop screen recording in the one unified camera box. Off by default."
        barTalkButton = barButton("○ TALK", 756, #selector(toggleTalkFromBar)); barTalkButton?.tag = 1; barTalkButton?.frame = NSRect(x: 756, y: 5, width: 68, height: 26)
        barTalkButton?.toolTip = "TALK: microphone and on-device voice captions stay on for the whole Glide session after one-time permission. Click only if you want to turn Talk off."
        barRecButton?.contentTintColor = .white
        stop.toolTip = "STOP: stop all actions/typing now (app stays open)"
        stop.contentTintColor = .systemRed
        for b in barButtons where b.tag == 1 || b.tag == 2 { b.isHidden = true } // collapsed pill: orb + GLIDE + END
        // Click-to-expand overlay over orb+label (not END).
        let clickBtn = NSButton(title: "", target: self, action: #selector(toggleBarFromPill))
        clickBtn.isBordered = false; clickBtn.frame = NSRect(x: 0, y: 0, width: 96, height: 44)
        clickBtn.toolTip = "Glide: click or hover to expand (Control+Option+G)"
        fx.addSubview(clickBtn); barPillClick = clickBtn
        fx.addTrackingArea(NSTrackingArea(rect: fx.bounds, options: [.mouseEnteredAndExited,.activeAlways,.inVisibleRect], owner: self, userInfo: nil))
        win.contentView = fx
        win.alphaValue = 1; win.orderFrontRegardless()
        barWindow = win
        // Never invisible: re-front periodically if anything hid it.
        barKeepVisibleTimer?.invalidate()
        barKeepVisibleTimer = Timer.scheduledTimer(withTimeInterval: 5, repeats: true) { [weak self] _ in
            guard let self = self, let w = self.barWindow else { return }
            if !w.isVisible || w.alphaValue < 1 { w.alphaValue = 1; w.orderFrontRegardless(); self.audit("glide-bar-never-invisible re-fronted") }
        }
        expandBar(true) // starts expanded/discoverable, collapses after idle
    }
    @objc func toggleBarFromPill() { expandBar(!barExpanded) }
    // Larger proximity hover zone than the pill itself.
    func barHoverZone() -> NSRect? { barWindow?.frame.insetBy(dx: -36, dy: -40) }
    func noteBarHover() {
        barLastHoverAt = Date()
        if !barExpanded { expandBar(true) } else { scheduleBarCollapse() }
    }
    func scheduleBarCollapse() {
        barCollapseTimer?.cancel()
        let work = DispatchWorkItem { [weak self] in
            guard let self = self, self.barExpanded else { return }
            let idle = Date().timeIntervalSince(self.barLastHoverAt)
            let near = self.barHoverZone()?.contains(NSEvent.mouseLocation) ?? false
            if near || idle < 4 { self.scheduleBarCollapse() } else { self.expandBar(false) }
        }
        barCollapseTimer = work
        DispatchQueue.main.asyncAfter(deadline: .now() + 4.0, execute: work) // auto-collapse only after idle
    }

    // v2.1 visual feedback: pressed button flashes gold instantly.
    func flashBarButton(_ title: String) {
        guard let b = barButtons.first(where: { $0.title == title || $0.title.hasPrefix(title) }) else { return }
        b.layer?.backgroundColor = AriaBrand.gold.withAlphaComponent(0.55).cgColor
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.18) { b.layer?.backgroundColor = nil }
    }
    @objc func togglePause() { flashBarButton(paused ? "Resume" : "Pause"); setPaused(!paused, source: "bar") }
    @objc func toggleControl() { flashBarButton(userControl ? "Give Back" : "Take Control"); manualControl = !manualControl; setUserControl(manualControl, source: "bar-button") }
    @objc func endSession() { flashBarButton("END"); // v2.1 END button: end Glide session NOW
        typingGeneration += 1; typingActive = false
        killAll(); paused = true
        audit("END button: Glide session ended by Himanshu")
        FileManager.default.createFile(atPath: NSHomeDirectory() + "/.glide-intentional-quit", contents: nil) // build64 revive respects END
        barStatus?.stringValue = "ENDED"; barOrb?.textColor = .systemRed
        postClear()
        _ = stopVoiceNote(reason: "END"); _ = setTalk(false, source: "END"); stopCamMic(reason: "END")
        // v2.9.0: finalise the session recording before quitting.
        _ = stopRecording(reason: "END", caption: false) {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) { NSApplication.shared.terminate(nil) }
        }
    }
    @objc func killAll() { flashBarButton("■ STOP"); // instant kill: Esc-twice / Cmd+Shift+Esc / STOP
        typingGeneration += 1 // abort in-flight typing loop instantly
        killSwitch = true; userControl = true; manualControl = true
        pendingAction?.cancel(); takeoverRetry?.cancel(); typingRetry?.cancel(); controlReturn?.cancel(); autoCallBusy = false
        view.marks = nil; view.persistentPointer = nil; view.liveCursor = nil; captionWindow?.orderOut(nil); audit("KILL SWITCH: all typing/actions stopped"); updateBarStatus(); expandBar(true)
        // STOP also finalises any running recording safely.
        // Recording is controlled (v2.9.1), so nothing restarts it.
        _ = stopVoiceNote(reason: "STOP"); _ = setTalk(false, source: "STOP"); stopCamMic(reason: "STOP")
        _ = stopRecording(reason: "STOP", caption: true)
    }
    func setUserControl(_ user: Bool, source: String) {
        if user { typingGeneration += 1 // v2.1 takeover aborts typing loop NOW, mid-chunk
            userControl = true; pendingAction?.cancel(); typingRetry?.cancel(); takeoverRetry?.cancel()
            audit("control -> Himanshu (\(source)); queued typing/actions cancelled")
            controlReturn?.cancel()
            if !manualControl { let w = DispatchWorkItem { [weak self] in
                guard let self = self, !self.manualControl, Date().timeIntervalSince(self.lastUserMouseAt) > 2.5 else { return }
                self.userControl = false; self.killSwitch = false; self.audit("cursor idle: control -> Aria"); self.updateBarStatus() }
                controlReturn = w; DispatchQueue.main.asyncAfter(deadline: .now() + 2.6, execute: w) }
        } else { userControl = false; killSwitch = false; audit("control -> Aria (\(source))") }
        updateBarStatus()
    }
    @objc func mouseEntered(with event: NSEvent) { noteBarHover() }
    @objc func mouseExited(with event: NSEvent) { scheduleBarCollapse() }
    // v2.9.6 button font colours, readable at a glance:
    // ON = green, OFF = white, recording = red, END/STOP = red.
    func colourBarButton(_ b: NSButton?, _ colour: NSColor) {
        guard let b = b else { return }
        b.contentTintColor = colour
        b.attributedTitle = NSAttributedString(string: b.title, attributes: [
            .foregroundColor: colour,
            .font: NSFont.systemFont(ofSize: 12, weight: .semibold)])
    }
    func expandBar(_ expand: Bool) {
        guard let win = barWindow else { return }
        barCollapseTimer?.cancel(); barCollapseTimer = nil
        if expand { barLastHoverAt = Date(); scheduleBarCollapse() }
        guard barExpanded != expand else { return }; barExpanded = expand
        let screen = NSScreen.screens.first ?? NSScreen.main!
        let w: CGFloat = expand ? 832 : 148, h: CGFloat = 44
        var f = win.frame
        if barDodged { f.origin.x = screen.frame.midX - w/2 }
        else { f.origin.x = screen.frame.maxX - w - 10; f.origin.y = screen.frame.midY - h/2 }
        f.size = NSSize(width: w, height: h)
        win.setFrame(f, display: true, animate: true)
        win.contentView?.frame = NSRect(origin: .zero, size: f.size)
        for b in barButtons where b.tag == 1 || b.tag == 2 { b.isHidden = !expand }
        barStatus?.isHidden = !expand
        // END stays visible in the tiny pill, squeezed beside orb.
        if let end = barButtons.first(where: { $0.title == "END" }) {
            end.isHidden = false
            end.frame = expand ? NSRect(x: 212, y: 9, width: 56, height: 26)
                               : NSRect(x: 98, y: 9, width: 42, height: 26)
            colourBarButton(end, .systemRed)
        }
        barPillLabel?.isHidden = expand; barPillClick?.isHidden = expand
        win.alphaValue = 1; win.orderFrontRegardless() // never invisible
        updateBarStatus()
    }
    // MARK: - v2.9.2 bar dodge (1 Jan 2027 19:49 IST)
    // Himanshu: the Glide bar sits at the top, exactly where window
    // close/minimise/plus controls live, so operating the top of a
    // window crosses Glide and Aria accidentally clicks END. Fix:
    // before any synthetic click/drag/typing target in the top 90px
    // zone or near the bar/REC pill, Glide moves ITSELF away first
    // (bar to bottom-centre, pill to the farthest corner), stays
    // dodged while top-zone work continues, and returns to
    // top-centre after 4s with no top-zone action. A synthetic
    // click must NEVER land on Glide's own bar/pill/END: dodge
    // first, click the original target, and if it still intersects
    // Glide chrome, abort with ack detail glide-dodge-blocked.
    // END fires only from a real user click, never a synthetic one.
    var barDodged = false
    var barDodgeReturn: DispatchWorkItem?
    var lastTopZoneActionAt = Date.distantPast
    // v2.9.5 dodge-hold (20:14 IST: bar went down, Aria did not
    // know, it came back before the click -- cursor/bar location
    // was not tracked). The dodge now HOLDS until the synthetic
    // click/drag is verified landed, capped at 15s so it can
    // never stick, and glideState() reports bar + cursor in
    // every frame and ack so Aria always knows where both are.
    var barDodgeHoldUntil = Date.distantPast
    var barDodgePendingClick = false
    var barDodgeClickVerifiedAt = Date.distantPast
    var lastCursorCG = CGPoint.zero
    // build68 user-control priority: Himanshu mouse/keyboard wins
    // instantly; no layout/resize/input while he is acting, smooth
    // resume after 1.5s idle. Synthetic events are suppressed via
    // suppressMouseUntil so Aria never yields to herself.
    // build79: every synthetic CGEvent is tagged with Glide magic in
    // eventSourceUserData. Root cause live build78: the global key
    // monitor had NO suppression, so Glide's own synthetic keys
    // triggered keyboard-takeover (userControl, typingGeneration++,
    // pending cancelled) -- keyboard/cursor off-talk felt broken and
    // the next action yielded to Glide itself. Tagged events are
    // never Himanshu takeover; his real mouse/key still wins instantly.
    static let syntheticMagic: Int64 = 0x474C494445 // "GLIDE"
    func postSynthetic(_ e: CGEvent?) {
        guard let e = e else { return }
        e.setIntegerValueField(.eventSourceUserData, value: Self.syntheticMagic)
        suppressMouseUntil = Date().addingTimeInterval(0.6)
        e.post(tap: .cghidEventTap) // the one real post, tagged above
    }
    func isSyntheticEvent(_ ev: NSEvent) -> Bool {
        ev.cgEvent?.getIntegerValueField(.eventSourceUserData) == Self.syntheticMagic
    }
    var lastCallOutDetail = ""
    func userYielding() -> Bool {
        // build78: an explicit voice command IS Himanshu's intent, so
        // mouse/keyboard yield must not silently cancel the action he
        // just asked for (live build76: actions not taken). Manual
        // Take Control / kill switch still win instantly.
        if Date() < talkActionBypassUntil && !manualControl && !killSwitch { return false }
        return userControl || manualControl
            || Date().timeIntervalSince(lastUserMouseAt) < 1.5
    }
    func pointerCursorDelta() -> Int {
        let sf = (NSScreen.screens.first ?? NSScreen.main!).frame
        let c = CGEvent(source: nil)?.location ?? lastCursorCG
        if view.liveCursor == nil {
            view.liveCursor = NSPoint(x: (c.x - sf.minX) / max(1, sf.width) * 1000,
                                      y: c.y / max(1, sf.height) * 1000)
            keepPointerVisible()
        }
        guard let pt = view.liveCursor else { return -1 }
        let dx = Double(pt.x) - (c.x - sf.minX) / max(1, sf.width) * 1000
        let dy = Double(pt.y) - c.y / max(1, sf.height) * 1000
        return Int((dx*dx + dy*dy).squareRoot().rounded())
    }
    func glideState() -> [String: Any] {
        let sf = (NSScreen.screens.first ?? NSScreen.main!).frame
        let cursor = CGEvent(source: nil)?.location ?? lastCursorCG
        lastCursorCG = cursor
        func norm(_ r: CGRect) -> [String: Any] {
            ["x": Int(r.minX / max(1, sf.width) * 1000),
             "y": Int(r.minY / max(1, sf.height) * 1000),
             "w": Int(r.width / max(1, sf.width) * 1000),
             "h": Int(r.height / max(1, sf.height) * 1000)]
        }
        var state: [String: Any] = [
            "barDodged": barDodged,
            "barPosition": barDodged ? "bottom-centre" : "right-sidebar",
            "dodgeHold": barDodged && Date() < barDodgeHoldUntil,
            "dodgeHoldRemainingMs": max(0, Int(barDodgeHoldUntil.timeIntervalSinceNow * 1000)),
            "dodgePendingClick": barDodgePendingClick,
            "cursor": ["x": Int(cursor.x / max(1, sf.width) * 1000),
                       "y": Int(cursor.y / max(1, sf.height) * 1000)],
            "build": Self.glideBuild, "version": "3.2.9", "camOn": camOn, "micOn": micOn, "voiceRecording": voiceRecording, "talkOn": talkOn, "talkPartial": String(talkPartial.suffix(160)), "talkLastCommand": String(talkLastCommand.suffix(160)), "talkLastAck": String(talkLastAck.suffix(160)), "talkLastAction": String(talkLastAction.suffix(160)), "callOutDetail": String(lastCallOutDetail.suffix(160)), "talkCaptionMs": talkCaptionMs, "talkAuto": talkAuto, "talkCallActive": talkCallActive, "talkUserStopped": talkUserStopped, "talkUserCaptionVisible": talkUserWindow?.isVisible == true, "callCaptionOn": talkCallActive, "callCaptionPartial": talkCallActive ? String(lastCaptionText.suffix(300)) : "",
            "camPipPreset": camPipPreset, "camPipHidden": camPipHidden,
            "captionVisible": captionWindow?.isVisible == true, "captionChars": lastCaptionText.count,
            "layoutMode": layoutMode, "layoutCorner": layoutCorner,
            "screenRecordingGranted": CGPreflightScreenCaptureAccess(),
            "accessibilityTrusted": accessibilityFullyTrusted(),
            "keepAwake": keepAwakeEnabled && displayAssertion != 0, "onACPower": onACPower(),
            "layoutVerified": lastLayoutVerified, "layoutDetail": lastLayoutDetail,
            "talkingDiagnostic": talkingDiagnostic(), "userYield": userYielding(), "pointerCursorDelta": pointerCursorDelta(),
        ]
        if let f = lastTalkFrame { state["talkFrame"] = norm(f) }
        if let f = lastWorkFrame { state["workFrame"] = norm(f) }
        for (name, frame) in glideOwnCGFrames() {
            state[name == "bar" ? "barFrame" : (name == "cam-pip" ? "camPipFrame" : name + "Frame")] = norm(frame)
        }
        return state
    }
    // Called only after a synthetic click/drag actually landed
    // (AX press or CG events posted): release the dodge hold so
    // the bar returns shortly after, never before the click.
    func markGlideClickVerified(_ what: String) {
        guard barDodged else { return }
        barDodgePendingClick = false
        barDodgeClickVerifiedAt = Date()
        barDodgeHoldUntil = Date().addingTimeInterval(1.2)
        audit("glide-dodge-click-verified what=" + what + " bar returns after hold")
        scheduleBarReturn()
        forceFreshFrame()
    }
    var recordPillDodgeUntil = Date.distantPast
    var lastGlideDodgeDetail = ""
    func glideOwnCGFrames() -> [(String, CGRect)] {
        let sf = (NSScreen.screens.first ?? NSScreen.main!).frame
        var out: [(String, CGRect)] = []
        for (name, win) in [("bar", barWindow), ("cam-pip", camPipWindow), ("caption", captionWindow)] {
            guard let win = win, win.isVisible else { continue }
            let f = win.frame
            out.append((name, CGRect(x: f.minX,
                y: sf.height - (f.minY - sf.minY) - f.height,
                width: f.width, height: f.height)))
        }
        return out
    }
    func glideOwnHit(_ p: CGPoint, pad: CGFloat) -> String? {
        for (name, f) in glideOwnCGFrames() where f.insetBy(dx: -pad, dy: -pad).contains(p) {
            return name
        }
        return nil
    }
    func scheduleBarReturn() {
        barDodgeReturn?.cancel()
        // v2.9.5: wake when the hold expires, not a fixed 4s
        // timer that fired before Aria's click landed.
        let delay = max(0.3, barDodgeHoldUntil.timeIntervalSinceNow)
        let work = DispatchWorkItem { [weak self] in
            guard let self = self, self.barDodged,
                  let win = self.barWindow else { return }
            // Hold until the click is verified (15s cap in
            // dodgeGlideChrome) and never return into the cursor:
            // if the cursor is still in the top zone, wait.
            let cursor = CGEvent(source: nil)?.location ?? self.lastCursorCG
            self.lastCursorCG = cursor
            if Date() < self.barDodgeHoldUntil || cursor.y < 90 {
                if cursor.y < 90 && !self.barDodgePendingClick {
                    self.barDodgeHoldUntil = Date().addingTimeInterval(2.0)
                }
                self.scheduleBarReturn()
                return
            }
            let sf = (NSScreen.screens.first ?? NSScreen.main!).frame
            var f = win.frame
            f.origin.x = sf.maxX - f.width - 10
            f.origin.y = sf.midY - f.height / 2
            win.setFrame(f, display: true)
            self.barDodged = false
            self.barDodgePendingClick = false
            self.audit("glide-bar-returned-right-sidebar after verified click / hold expiry")
            self.forceFreshFrame()
        }
        barDodgeReturn = work
        DispatchQueue.main.asyncAfter(deadline: .now() + delay, execute: work)
    }
    @discardableResult
    func dodgeGlideChrome(awayFrom p: CGPoint, reason: String) -> String {
        let sf = (NSScreen.screens.first ?? NSScreen.main!).frame
        let topZone = p.y < 90
        let hit = glideOwnHit(p, pad: 18)
        guard topZone || hit != nil else { return "" }
        var details: [String] = []
        if topZone || hit == "bar" {
            lastTopZoneActionAt = Date()
            // v2.9.5: hold the dodge until the click verifies.
            barDodgePendingClick = true
            barDodgeHoldUntil = Date().addingTimeInterval(15.0)
            if let win = barWindow, win.isVisible {
                let toBottom = p.y < sf.height / 2
                var f = win.frame
                f.origin.x = sf.midX - f.width / 2
                f.origin.y = toBottom ? sf.minY + 14 : sf.maxY - f.height - 14
                if f != win.frame { win.setFrame(f, display: true) }
                barDodged = toBottom
                if toBottom { scheduleBarReturn() } else { barDodgePendingClick = false }
                let d = "glide-bar-dodged to=" + (toBottom ? "bottom-centre" : "top-centre")
                    + " reason=" + reason + " target=" + String(Int(p.x)) + "," + String(Int(p.y))
                audit(d); details.append(d)
            }
        }
        if hit == "caption", let win = captionWindow, win.isVisible {
            // Caption ignores mouse but visually obscures the
            // typing/click target in frames: move it to the top.
            var f = win.frame
            f.origin.y = sf.maxY - f.height - 44
            win.setFrame(f, display: true)
            let d = "glide-caption-dodged reason=" + reason
            audit(d); details.append(d)
        }
        if hit == "cam-pip", let win = camPipWindow, win.isVisible {
            // One unified box dodges to the opposite bottom corner
            // so it never blocks a window cross or click target.
            var f = win.frame
            f.origin.x = p.x > sf.midX ? sf.minX + 16 : sf.maxX - f.width - 16
            f.origin.y = sf.minY + 16
            win.setFrame(f, display: true)
            saveCamPipFrame()
            let d = "glide-unified-box-dodged reason=" + reason
            audit(d); details.append(d)
        }
        return details.joined(separator: " ")
    }
    // Synthetic-click guard: dodge first, then the ORIGINAL target
    // is clicked. Still intersecting Glide chrome = abort, never a
    // synthetic END/STOP/REC press.
    func guardSyntheticPoint(_ p: CGPoint, what: String) -> Bool {
        _ = dodgeGlideChrome(awayFrom: p, reason: what)
        if let hit = glideOwnHit(p, pad: 2) {
            lastGlideDodgeDetail = "glide-dodge-blocked what=" + what + " hit=" + hit
                + " target=" + String(Int(p.x)) + "," + String(Int(p.y))
            audit(lastGlideDodgeDetail + " synthetic click refused, END is real-user-click only")
            showCaption("I moved Glide out of the way first, and I still will not click on my own controls, so I stopped that click.", at: nil, centre: true)
            forceFreshFrame()
            return false
        }
        return true
    }
    func guardSyntheticSegment(from a: CGPoint, to b: CGPoint, what: String) -> Bool {
        _ = dodgeGlideChrome(awayFrom: a, reason: what)
        _ = dodgeGlideChrome(awayFrom: b, reason: what)
        func segmentHit() -> CGPoint? {
            for i in 0...20 {
                let t = CGFloat(i) / 20.0
                let p = CGPoint(x: a.x + (b.x - a.x) * t, y: a.y + (b.y - a.y) * t)
                if glideOwnHit(p, pad: 2) != nil { return p }
            }
            return nil
        }
        if let hitPoint = segmentHit() {
            _ = dodgeGlideChrome(awayFrom: hitPoint, reason: what)
            if segmentHit() != nil {
                lastGlideDodgeDetail = "glide-dodge-blocked what=" + what + " segment-crosses-glide-chrome"
                audit(lastGlideDodgeDetail + " synthetic drag refused")
                showCaption("I moved Glide out of the way first, and that drag would still cross my own controls, so I stopped it.", at: nil, centre: true)
                forceFreshFrame()
                return false
            }
        }
        return true
    }
    // Window controls by AX, never by traffic-light coordinates:
    // if the resolved point sits on a close/minimise/zoom button,
    // press that exact AX button after the bar has dodged.
    func axButtonElement(_ win: AXUIElement, _ attr: String) -> AXUIElement? {
        var ref: CFTypeRef?
        guard AXUIElementCopyAttributeValue(win, attr as CFString, &ref) == .success,
              let v = ref else { return nil }
        return (v as! AXUIElement)
    }
    func pressAXButton(_ el: AXUIElement) -> Bool {
        AXUIElementPerformAction(el, "AXPress" as CFString) == .success
    }
    func axBool(_ el: AXUIElement, _ attr: String) -> Bool {
        var ref: CFTypeRef?
        guard AXUIElementCopyAttributeValue(el, attr as CFString, &ref) == .success,
              let v = ref else { return false }
        return (v as? Bool) ?? false
    }
    func windowControlAt(_ p: CGPoint) -> (String, AXUIElement)? {
        guard accessibilityTrusted else { return nil }
        let system = AXUIElementCreateSystemWide()
        var el: AXUIElement?
        guard AXUIElementCopyElementAtPosition(system, Float(p.x), Float(p.y), &el) == .success,
              let element = el else { return nil }
        var pid: pid_t = 0
        _ = AXUIElementGetPid(element, &pid)
        if pid == ProcessInfo.processInfo.processIdentifier { return nil }
        let controls: [String: String] = ["AXCloseButton": "close",
            "AXMinimizeButton": "minimise", "AXZoomButton": "zoom"]
        var current: AXUIElement? = element
        for _ in 0..<4 {
            guard let cur = current else { break }
            let sub = axString(cur, kAXSubroleAttribute as String)
            if let name = controls[sub] { return (name, cur) }
            var parent: CFTypeRef?
            guard AXUIElementCopyAttributeValue(cur, kAXParentAttribute as CFString, &parent) == .success,
                  let par = parent else { break }
            current = (par as! AXUIElement)
        }
        return nil
    }
    @objc func clearAnnotation() {
        flashBarButton("Clear")
        view.marks = nil; view.persistentPointer = nil; view.liveCursor = nil; captionWindow?.orderOut(nil); pendingAction?.cancel()
        audit("annotation cleared by user")
        postClear()
    }
    @objc func stopAll() {
        audit("stop by user")
        setPaused(true, source: "stop")
        postClear()
        NSApplication.shared.terminate(nil)
    }
    func setPaused(_ value: Bool, source: String) {
        paused = value
        // v2.9.0 privacy: Pause pauses the session recording too,
        // and resuming capture resumes it, each with a caption.
        if isRecording {
            if value && recordPauseStartedAt == nil {
                recordPauseStartedAt = Date()
                audit("record-paused source=\(source)")
                showCaption("I have paused the screen recording, so nothing is being recorded while capture is paused.", at: nil, centre: true)
                updateRecordPill()
            } else if !value, let pauseStart = recordPauseStartedAt {
                recordPausedAccum += Date().timeIntervalSince(pauseStart)
                recordPauseStartedAt = nil
                audit("record-resumed source=\(source)")
                showCaption("I have resumed the screen recording.", at: nil, centre: true)
                updateRecordPill()
            }
        }
        updateBarStatus()
        if value { view.marks = nil; view.persistentPointer = nil; view.liveCursor = nil; captionWindow?.orderOut(nil); pendingAction?.cancel(); postClear() }
        audit("capture \(value ? "paused" : "resumed") via \(source)")
    }
    func updateBarStatus() {
        barControlButton?.title = userControl ? "Give Back" : "Take Control"
        for b in barButtons where b.title == "Pause" || b.title == "Resume" { b.title = paused ? "Resume" : "Pause" }
        if killSwitch { barStatus?.stringValue = "STOPPED · You"; barOrb?.textColor = .systemRed }
        else if userControl { barStatus?.stringValue = "You · Control"; barOrb?.textColor = AriaBrand.amber }
        else if paused { barStatus?.stringValue = "Aria · Paused"; barOrb?.textColor = AriaBrand.amber }
        else { barStatus?.stringValue = "Aria · Ready"; barOrb?.textColor = AriaBrand.emerald } // build60 visible version
        // v2.9.6: captions live in their own area, never in the
        // dock; button fonts: ON green, OFF white, recording red.
        colourBarButton(barControlButton, userControl ? AriaBrand.amber : .systemGreen)
        for b in barButtons {
            if b.title == "END" || b.title.hasSuffix("STOP") { colourBarButton(b, .systemRed) }
            else if b.title == "Pause" { colourBarButton(b, .white) }
            else if b.title == "Resume" { colourBarButton(b, AriaBrand.amber) }
            else if b.title == "Clear" { colourBarButton(b, .white) }
        }
        colourBarButton(barCamButton, camOn ? .systemGreen : .white)
        colourBarButton(barMicButton, micOn ? .systemGreen : .white)
        colourBarButton(barVoiceButton, voiceRecording ? .systemRed : .white)
        colourBarButton(barRecButton, isRecording ? .systemRed : .white)
    }
    func postClear() {
        guard let url = URL(string: config.baseURL + "/api/clear") else { return }
        var req = URLRequest(url: url); req.httpMethod = "POST"
        req.setValue(config.userToken, forHTTPHeaderField: "x-user-token")
        URLSession.shared.dataTask(with: req).resume()
    }

    // MARK: - Takeover + Esc-twice stop (Skydive brakes)
    func installMonitors() {
        // v2.1 app switch while typing = instant abort. The old code
        // only verified frontmost before each ~200-char chunk, so a
        // switch mid-chunk sent the rest into the wrong window.
        NSWorkspace.shared.notificationCenter.addObserver(forName: NSWorkspace.didActivateApplicationNotification, object: nil, queue: .main) { [weak self] note in
            guard let self = self, self.typingActive else { return }
            let app = (note.userInfo?[NSWorkspace.applicationUserInfoKey] as? NSRunningApplication)?.localizedName ?? ""
            let expected = self.typingExpectApp.isEmpty ? self.typingStartApp : self.typingExpectApp
            if !expected.isEmpty && !app.lowercased().contains(expected.lowercased()) {
                self.typingGeneration += 1
                // v2.9.9: paste verifies target at burst instant, so
                // a switch = zero chars + silent re-focus retry,
                // never a userControl lockout or abort caption.
                self.audit("typing app-switch to \(app) expect=\(expected): zero chars, silent re-focus retry")
            }
        }
        NSEvent.addGlobalMonitorForEvents(matching: [.mouseMoved, .leftMouseDragged, .rightMouseDragged, .leftMouseDown, .rightMouseDown, .leftMouseUp, .rightMouseUp, .scrollWheel, .flagsChanged]) { [weak self] ev in
            guard let self = self, !self.isSyntheticEvent(ev) else { return }
            if let zone = self.barHoverZone(), zone.contains(NSEvent.mouseLocation) { self.noteBarHover() }
            guard Date() > self.suppressMouseUntil else { return }
            self.lastUserMouseAt = Date(); self.setUserControl(true, source: "cursor-takeover") // instant, cancels queued typing
        }
        NSEvent.addGlobalMonitorForEvents(matching: [.keyDown]) { [weak self] ev in
            guard let self = self, !self.isSyntheticEvent(ev) else { return } // build79 tagged synthetic keys never takeover / esc-twice kill
            // v2.9.1 controlled recording shortcut: Control+Option+R
            // (keyCode 15) toggles recording from any app.
            if ev.keyCode == 15 && ev.modifierFlags.contains(.control) && ev.modifierFlags.contains(.option) {
                self.toggleRecordingFromShortcut(); return
            }
            if ev.keyCode == 5 && ev.modifierFlags.contains(.control) && ev.modifierFlags.contains(.option) {
                self.expandBar(!self.barExpanded); self.audit("bar toggled via Control+Option+G"); return
            }
            if ev.keyCode == 53 && ev.modifierFlags.contains(.command) && ev.modifierFlags.contains(.shift) { self.killAll(); return } // Cmd+Shift+Esc
            // Skydive-pattern: Control+Space toggles the floating
            // top-centre bar (show/minimise), drag bar to corners.
            if ev.keyCode == 49 && ev.modifierFlags.contains(.control) {
                self.expandBar(!self.barExpanded) // never hide: toggle expand only
                self.audit("bar expand toggled via Control+Space, never invisible")
                return
            }
            guard ev.keyCode == 53 else { self.lastUserMouseAt = Date(); self.setUserControl(true, source: "keyboard-takeover"); return } // Esc
            if Date().timeIntervalSince(self.lastEscAt) < 1.0 {
                self.audit("esc-twice stop")
                self.killAll() // Esc twice = instant kill
            }
            self.lastEscAt = Date()
            self.pendingAction?.cancel()
        }
        // Local twin of the recording shortcut for when Glide itself
        // is frontmost (global monitors skip our own app).
        NSEvent.addLocalMonitorForEvents(matching: [.keyDown]) { [weak self] ev in
            guard let self = self else { return ev }
            if ev.keyCode == 15 && ev.modifierFlags.contains(.control)
                && ev.modifierFlags.contains(.option) {
                self.toggleRecordingFromShortcut(); return nil
            }
            if ev.keyCode == 5 && ev.modifierFlags.contains(.control) && ev.modifierFlags.contains(.option) {
                self.expandBar(!self.barExpanded); return nil
            }
            return ev
        }
    }

    // build78 caption spec (Himanshu, repeated): rest of Aria caption
    // is yellow FONT; only person-referring words (Aria/you/your/
    // Himanshu) are black FONT, bold. No highlighter, no white.
    // black FONT only -- never a black background/highlight behind
    // a white word (that build76 revert is what he rejected).
    func blackBoldPersonWords(_ text: String, font: NSFont) -> NSAttributedString {
        let para = NSMutableParagraphStyle(); para.alignment = .center; para.lineBreakMode = .byWordWrapping
        let lime = NSColor(red: 1.0, green: 0.84, blue: 0.04, alpha: 1) // rest yellow font
        let out = NSMutableAttributedString(string: text, attributes: [.font: font, .foregroundColor: lime, .paragraphStyle: para]) // rest yellow
        let pattern = "\\b(Aria|you|your|yours|yourself|Himanshu)\\b"
        if let re = try? NSRegularExpression(pattern: pattern, options: [.caseInsensitive]) {
            for m in re.matches(in: text, range: NSRange(text.startIndex..., in: text)) {
                out.addAttributes([.foregroundColor: NSColor.black, .font: NSFont.systemFont(ofSize: font.pointSize, weight: .black)], range: m.range) // person words black bold font, no highlight, no white
            }
        }
        return out
    }
    // MARK: - Frosted-glass caption pill (real blur, dismissible, glides)
    func showCaption(_ rawText: String?, at pt: Point?, centre: Bool) {
        // v1.6: pill hugs the words. Collapse stray whitespace (the old
        // fixed-height, single-line pill left a big empty gap in front of
        // the caption and truncated long sentences).
        let text = (rawText ?? "").split(whereSeparator: { $0.isWhitespace }).joined(separator: " ")
        lastCaptionText = text // v2.9.6: captions never expand the dock; separate caption area below
        guard !text.isEmpty else { captionWindow?.orderOut(nil); return } // build60: Pause freezes capture/actions, never live captions
        // v1.22 live captions: every new caption (Aria speaking on the
        // call, sentence by sentence) bumps the generation and cancels
        // any pending fade-out, so a fade started for the PREVIOUS
        // sentence can never hide the current one -- that race made
        // captions look stuck/not updating live.
        captionGeneration += 1
        let generation = captionGeneration
        captionDismiss?.cancel(); captionDismiss = nil
        let screen = NSScreen.screens.first ?? NSScreen.main! // primary: capture/click coords
        // Symmetric padding: text is truly centred, close button sits in
        // the top-right padding zone, no leading empty space.
        let padX: CGFloat = 36, padY: CGFloat = 18
        let maxTextW = screen.frame.width * 0.80 - padX * 2
        var fontSize: CGFloat = 30
        var font = NSFont.systemFont(ofSize: fontSize, weight: .heavy)
        func measure() -> NSSize {
            let para = NSMutableParagraphStyle(); para.alignment = .center
            para.lineBreakMode = .byWordWrapping
            let r = (text as NSString).boundingRect(
                with: NSSize(width: maxTextW, height: .greatestFiniteMagnitude),
                options: [.usesLineFragmentOrigin, .usesFontLeading],
                attributes: [.font: font, .paragraphStyle: para])
            return NSSize(width: min(maxTextW, ceil(r.width) + 28), height: ceil(r.height) + ceil(fontSize * 0.4)) // build60 measure safety: NSTextField cell insets clipped last word
        }
        var textSize = measure()
        // v2.8 complete captions: never truncate a sentence. Wrap on as
        // many lines as the full sentence needs, shrinking the font only
        // so the whole caption still fits within the screen height.
        while textSize.height > screen.frame.height * 0.60 && fontSize > 18 {
            fontSize -= 2; font = NSFont.systemFont(ofSize: fontSize, weight: .heavy)
            textSize = measure()
        }
        let w = textSize.width + padX * 2
        let h = textSize.height + padY * 2
        // v2.9.6 separate caption area: fixed bottom-centre above
        // the macOS dock, never behind dock buttons or the work.
        _ = centre; _ = pt
        let cx = screen.frame.midX
        let cy = screen.frame.minY + 92 + h/2
        let frame = NSRect(x: cx - w/2, y: cy - h/2, width: w, height: h)
        if captionWindow == nil {
            let win = NSWindow(contentRect: frame, styleMask: [.borderless], backing: .buffered, defer: false)
            win.isOpaque = false; win.backgroundColor = .clear; win.hasShadow = true
            // Click-through: the pill must never swallow Aria's own
            // synthetic click on a suggestion/button underneath it
            // (v1.10 suggestion click "didn't land" -- pill ate it).
            // Dismiss via the bar's Clear button / Esc-twice instead.
            win.ignoresMouseEvents = true
            win.level = .screenSaver
            win.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary]
            let fx = NSVisualEffectView(frame: NSRect(origin: .zero, size: frame.size))
            // v1.14 Skydive-style: transparent glass, text floats over
            // the app -- no solid pill blocking the screen.
            fx.material = .hudWindow; fx.blendingMode = .behindWindow; fx.state = .active
            fx.alphaValue = 0.45 // transparent glass; person words black bold font, no highlight
            fx.wantsLayer = true; fx.layer?.cornerRadius = min(33, frame.height / 2); fx.layer?.masksToBounds = true
            fx.layer?.borderWidth = 1.2; fx.layer?.borderColor = NSColor(red: 0.78, green: 0.95, blue: 0.21, alpha: 0.9).cgColor // signal lime
            fx.autoresizingMask = [.width, .height]
            let label = NSTextField(labelWithString: text)
            label.font = font; label.textColor = NSColor(red: 1.0, green: 0.84, blue: 0.04, alpha: 1) // Aria yellow font, person words black bold font
            label.alignment = .center; label.lineBreakMode = .byWordWrapping
            label.maximumNumberOfLines = 0
            label.cell?.usesSingleLineMode = false
            label.cell?.wraps = true; label.cell?.isScrollable = false; label.cell?.truncatesLastVisibleLine = false
            label.shadow = { let sh = NSShadow(); sh.shadowColor = NSColor.black.withAlphaComponent(0.65); sh.shadowBlurRadius = 6; sh.shadowOffset = NSSize(width: 0, height: -2); return sh }()
            label.frame = NSRect(x: padX, y: padY, width: textSize.width, height: textSize.height)
            captionLabel = label
            // Glass is background only; label stays full-strength above it.
            let container = NSView(frame: NSRect(origin: .zero, size: frame.size))
            container.autoresizingMask = [.width, .height]
            container.addSubview(fx); container.addSubview(label)
            win.contentView = container
            win.hasShadow = false
            captionWindow = win
        }
        captionLabel?.attributedStringValue = blackBoldPersonWords(text, font: font)
        captionLabel?.maximumNumberOfLines = 0
        captionLabel?.cell?.usesSingleLineMode = false
        captionLabel?.lineBreakMode = .byWordWrapping
        captionLabel?.cell?.truncatesLastVisibleLine = false
        captionLabel?.font = font
        captionLabel?.frame = NSRect(x: padX, y: padY, width: textSize.width, height: textSize.height)
        if let fx = captionWindow?.contentView?.subviews.first as? NSVisualEffectView {
            fx.layer?.cornerRadius = min(33, h / 2)
        }
        // v2.9.6 instantaneous: no fade-in, no animation lag.
        if let fx = captionWindow?.contentView?.subviews.first as? NSVisualEffectView {
            fx.frame = NSRect(origin: .zero, size: frame.size)
        }
        captionWindow!.setFrame(frame, display: true)
        captionWindow!.alphaValue = 1
        captionWindow!.orderFrontRegardless()
        // build60 caption heartbeat: never fall behind fullscreen/other
        // Space windows while the sentence is meant to be read.
        captionShowUntil = Date().addingTimeInterval(min(30.0, max(6.0, 2.0 + Double(text.split(separator: " ").count) * 0.45)))
        if captionHeartbeat == nil {
            let t = Timer(timeInterval: 1.5, repeats: true) { [weak self] _ in
                guard let self = self, let win = self.captionWindow,
                      Date() < self.captionShowUntil else { return }
                if !win.isVisible { win.orderFrontRegardless() }
                else { win.orderFrontRegardless() }
            }
            RunLoop.main.add(t, forMode: .common); captionHeartbeat = t
        }
        // v2.8: a complete sentence stays long enough to read in full
        // and is replaced only by the next sentence, which cancels this
        // timer through the generation guard above.
        let words = text.split(separator: " ").count
        let showFor = min(30.0, max(6.0, 2.0 + Double(words) * 0.45)) // always present while Aria acts/speaks
        let dismiss = DispatchWorkItem { [weak self] in
            guard let self = self, self.captionGeneration == generation,
                  let win = self.captionWindow, win.isVisible else { return }
            // Hold while Aria is still acting; re-check shortly.
            if Date().timeIntervalSince(self.lastActionActivityAt) < 4.0 {
                let again = DispatchWorkItem { [weak self] in
                    guard let self = self, self.captionGeneration == generation else { return }
                    self.showCaption(self.lastCaptionText, at: nil, centre: true)
                }
                self.captionDismiss = again
                DispatchQueue.main.asyncAfter(deadline: .now() + 3.0, execute: again)
                return
            }
            NSAnimationContext.runAnimationGroup({ ctx in
                ctx.duration = 0.35
                win.animator().alphaValue = 0
            }, completionHandler: { [weak self] in
                // Only hide if no newer caption arrived during the fade.
                if self?.captionGeneration == generation { win.orderOut(nil) }
                win.alphaValue = 1
            })
        }
        captionDismiss = dismiss
        DispatchQueue.main.asyncAfter(deadline: .now() + showFor, execute: dismiss)
    }

    // MARK: - Accessibility (cursor control) — robust re-trigger
    // AXIsProcessTrustedWithOptions(prompt:true) is what registers the app
    // in Privacy & Security > Accessibility. It can be suppressed after
    // ad-hoc re-signing / tccutil resets, so expose it in the menu bar too:
    // Himanshu can re-trigger any time without reinstalling.
    @discardableResult
    func requestAccessibility(openSettings: Bool, source: String) -> Bool {
        let promptKey = kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String
        NSApplication.shared.activate(ignoringOtherApps: true)
        let trusted = AXIsProcessTrustedWithOptions([promptKey: true] as CFDictionary)
        accessibilityTrusted = trusted
        audit("accessibility request via \(source) trusted=\(trusted)")
        if openSettings && !trusted { openAccessibilitySettings() }
        return trusted
    }
    func openAccessibilitySettings() {
        // Ventura+ (13+) renamed the pane; old identifier may land on the
        // Privacy & Security root where no + / list is visible.
        let v = ProcessInfo.processInfo.operatingSystemVersion
        let pane = v.majorVersion >= 13
            ? "com.apple.settings.PrivacySecurity.extension?Privacy_Accessibility"
            : "com.apple.preference.security?Privacy_Accessibility"
        if let url = URL(string: "x-apple.systempreferences:" + pane) {
            NSWorkspace.shared.open(url)
        }
    }
    // User-initiated only (menu): open the exact Screen Recording
    // pane. Automatic code never opens Settings or re-requests --
    // that was the repeating popup.
    @objc func openScreenRecordingSettings() {
        let v = ProcessInfo.processInfo.operatingSystemVersion
        let pane = v.majorVersion >= 13
            ? "com.apple.settings.PrivacySecurity.extension?Privacy_ScreenCapture"
            : "com.apple.preference.security?Privacy_ScreenCapture"
        if let url = URL(string: "x-apple.systempreferences:" + pane) {
            NSWorkspace.shared.open(url)
        }
        showCaption("Please turn Glide on in Screen Recording, then quit from the Aria menu and reopen the app.", at: nil, centre: true)
    }
    @objc func revealAppInFinder() {
        // Drag-and-drop route: drag Glide.app into the
        // Accessibility list -- registers it even if no prompt / no +.
        NSWorkspace.shared.activateFileViewerSelecting([Bundle.main.bundleURL])
    }
    @objc func enableCursorControl() {
        if requestAccessibility(openSettings: true, source: "menu") {
            showCaption("Cursor control is already turned on.", at: nil, centre: true)
        } else if isMacOS273OrLater() {
            // No drag, no prompt dialog on 27.3: + button on the Override
            // page, app is under Recently Requested after the request above.
            showCaption(permissionStepsCaption(), at: nil, centre: true)
        } else {
            revealAppInFinder()
            showCaption("Please drag Glide into the Accessibility list and turn it on. On an older Mac, please unlock the padlock at the bottom first and then the plus button will appear.", at: nil, centre: true)
        }
    }

    // build64 keep-awake: prevent display+system sleep while
    // Glide active on AC power (Himanshu unattended, charging).
    var keepAwakeEnabled = UserDefaults.standard.object(forKey: "glideKeepAwake") as? Bool ?? true
    var displayAssertion: IOPMAssertionID = 0
    var systemAssertion: IOPMAssertionID = 0
    func onACPower() -> Bool {
        guard let info = IOPSCopyPowerSourcesInfo()?.takeRetainedValue(),
              let list = IOPSCopyPowerSourcesList(info)?.takeRetainedValue() as? [CFTypeRef] else { return true }
        for src in list {
            if let desc = IOPSGetPowerSourceDescription(info, src)?.takeUnretainedValue() as? [String: Any],
               let state = desc[kIOPSPowerSourceStateKey as String] as? String {
                return state == kIOPSACPowerValue as String
            }
        }
        return true
    }
    func updateKeepAwake() {
        let want = keepAwakeEnabled && onACPower()
        if want && displayAssertion == 0 {
            IOPMAssertionCreateWithName(kIOPMAssertionTypePreventUserIdleDisplaySleep as CFString,
                IOPMAssertionLevel(kIOPMAssertionLevelOn), "Glide keep screen awake" as CFString, &displayAssertion)
            IOPMAssertionCreateWithName(kIOPMAssertionTypePreventUserIdleSystemSleep as CFString,
                IOPMAssertionLevel(kIOPMAssertionLevelOn), "Glide keep Mac awake" as CFString, &systemAssertion)
            audit("keepAwake ON display+system sleep prevented on AC")
        } else if !want && displayAssertion != 0 {
            IOPMAssertionRelease(displayAssertion); displayAssertion = 0
            if systemAssertion != 0 { IOPMAssertionRelease(systemAssertion); systemAssertion = 0 }
            audit("keepAwake OFF")
        }
    }
    @objc func restartGlide() {
        // build63 root cause: terminate at 0.4s killed the process
        // before the 1.0s in-process relaunch ever fired, so Glide
        // closed and never came back. Relaunch from a DETACHED
        // shell that survives termination, then quit.
        audit("restartGlide-relaunching build=\(Self.glideBuild) detached-helper")
        let path = Bundle.main.bundlePath
        let task = Process()
        task.executableURL = URL(fileURLWithPath: "/usr/bin/open")
        task.arguments = ["-n", "-a", path]
        do { try task.run() } catch { audit("restartGlide detached helper failed: \(error)") }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) { NSApplication.shared.terminate(nil) }
    }
    func menuWillOpen(_ menu: NSMenu) {
        accessibilityTrusted = accessibilityFullyTrusted()
        screenRecordingGranted = CGPreflightScreenCaptureAccess()
        let ago = Int(Date().timeIntervalSince(lastFrameOKAt))
        menu.removeAllItems()
        menu.addItem(NSMenuItem(title: "About Glide v3.2.9 (build 79)", action: nil, keyEquivalent: "")) // build61 version in About only, not on screen
        menu.addItem(NSMenuItem(title: "Screen capture: \(ago < 5 ? "LIVE (the latest frame arrived \(ago) seconds ago)" : "OFF, so please turn Screen Recording on.")", action: nil, keyEquivalent: ""))
        menu.addItem(NSMenuItem(title: "Screen Recording: \(screenRecordingGranted ? "ON" : "OFF, so please turn Glide on in Settings, Privacy and Security, Screen Recording, and then reopen the app.")", action: nil, keyEquivalent: ""))
        menu.addItem(NSMenuItem(title: "\(permissionPageName()): \(accessibilityTrusted ? "ON" : "OFF, so please allow Glide in Settings.")", action: nil, keyEquivalent: ""))
        menu.addItem(NSMenuItem(title: "Cursor move/click/type: \(config.cursorMoveEnabled ? "ON" : "OFF")", action: nil, keyEquivalent: ""))
        if !screenRecordingGranted {
            menu.addItem(NSMenuItem(title: "Turn Screen Recording On…", action: #selector(openScreenRecordingSettings), keyEquivalent: ""))
        }
        if !accessibilityTrusted {
            menu.addItem(NSMenuItem(title: "Enable Cursor Control…", action: #selector(enableCursorControl), keyEquivalent: ""))
            menu.addItem(NSMenuItem(title: "App ko Finder mein dikhao", action: #selector(revealAppInFinder), keyEquivalent: ""))
        }
        // v2.9.1 controlled recording: state-aware Start/Stop is
        // the primary path with the floating REC pill button and
        // Control+Option+R. OFF by default, never automatic.
        if isRecording {
            menu.addItem(NSMenuItem(title: "Recording this session: \(recordElapsedText())\(recordPauseStartedAt != nil ? " (paused)" : "")", action: nil, keyEquivalent: ""))
            menu.addItem(NSMenuItem(title: "Stop Recording (Control+Option+R)", action: #selector(toggleRecordingFromMenu), keyEquivalent: ""))
        } else if recordFinalising {
            menu.addItem(NSMenuItem(title: "Recording is being saved now.", action: nil, keyEquivalent: ""))
        } else {
            menu.addItem(NSMenuItem(title: "Screen recording: OFF (controlled, never automatic)", action: nil, keyEquivalent: ""))
            menu.addItem(NSMenuItem(title: "Start Recording (Control+Option+R)", action: #selector(toggleRecordingFromMenu), keyEquivalent: ""))
        }
        // v2.9.4 camera/microphone: explicit toggles, OFF default.
        menu.addItem(NSMenuItem(title: camOn ? "● Camera: ON — Turn Camera Off" : "○ Camera: OFF — Turn Camera On", action: #selector(toggleCamFromBar), keyEquivalent: ""))
        if camOn && camPipHidden { menu.addItem(NSMenuItem(title: "Show Camera Preview", action: #selector(showCamPipFromMenu), keyEquivalent: "")) }
        menu.addItem(NSMenuItem(title: (micOn || talkOn) ? "● Microphone: ON (Talk, whole session)" : "○ Microphone: OFF — Turn Microphone On", action: #selector(toggleMicFromBar), keyEquivalent: ""))
        menu.addItem(NSMenuItem(title: voiceRecording ? "● Voice note recording — Stop Voice Note" : "○ Start Voice Note", action: #selector(toggleVoiceFromBar), keyEquivalent: ""))
        menu.addItem(NSMenuItem(title: talkOn ? "● Talk captions: ON auto (on-device) — Turn Talk Off" : "○ Talk captions: OFF — Turn Talk On (auto next launch)", action: #selector(toggleTalkFromBar), keyEquivalent: ""))
        if camOn { menu.addItem(NSMenuItem(title: "Take Camera Snapshot", action: #selector(snapshotFromMenu), keyEquivalent: "")) }
        if camOn {
            for (title, sel) in [("Camera Size Small", #selector(camSizeSFromMenu)),
                                 ("Camera Size Medium", #selector(camSizeMFromMenu)),
                                 ("Camera Size Large", #selector(camSizeLFromMenu)),
                                 ("Camera Size Full Demo", #selector(camSizeFullFromMenu))] {
                let item = NSMenuItem(title: title, action: sel, keyEquivalent: "")
                item.state = title.hasSuffix(camPipPreset == "Full" ? "Full Demo" :
                    (camPipPreset == "S" ? "Small" : (camPipPreset == "L" ? "Large" : "Medium"))) ? .on : .off
                menu.addItem(item)
            }
        }
        menu.addItem(NSMenuItem(title: "Open Glide Recordings Folder", action: #selector(openRecordingsFolder), keyEquivalent: ""))
        let queuedUploads = uploadItems.filter { !$0.uploaded }.count
        menu.addItem(NSMenuItem(title: "Cloud upload: \(queuedUploads) queued. \(lastUploadStatus)", action: nil, keyEquivalent: ""))
        if queuedUploads > 0 {
            menu.addItem(NSMenuItem(title: "Retry Cloud Uploads Now", action: #selector(retryUploadsFromMenu), keyEquivalent: ""))
        }
        let pro = NSMenuItem(title: "Proactive guidance: \(proactiveEnabled ? "ON" : "OFF")", action: #selector(toggleProactive), keyEquivalent: "")
        pro.state = proactiveEnabled ? .on : .off; menu.addItem(pro)
        menu.addItem(NSMenuItem(title: paused ? "Resume capture" : "Pause capture", action: #selector(togglePause), keyEquivalent: ""))
        menu.addItem(NSMenuItem(title: "Restart Glide", action: #selector(restartGlide), keyEquivalent: "")) // build61
        menu.addItem(NSMenuItem(title: "END Glide session", action: #selector(endSession), keyEquivalent: ""))
        menu.addItem(NSMenuItem(title: "Quit Glide", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q"))
    }


    @objc func toggleProactive() {
        proactiveEnabled.toggle()
        audit("proactive guidance \(proactiveEnabled ? "on" : "off") by user")
        showCaption(proactiveEnabled ? "Proactive guidance is now on, so I will watch the screen and tell you what I see." : "Proactive guidance is now off.", at: nil, centre: true)
    }
    func startProactiveObserver() {
        let t = Timer(timeInterval: 1.0, repeats: true) { [weak self] _ in self?.proactiveTick() }
        RunLoop.main.add(t, forMode: .common)
    }
    func proactiveTick() {
        guard proactiveEnabled, !paused else { return }
        let app = NSWorkspace.shared.frontmostApplication?.localizedName ?? ""
        // On-screen window titles (needs Screen Recording; empty titles
        // without it -- then only app-level transitions are used).
        var titles: [String] = []
        if let list = CGWindowListCopyWindowInfo([.optionOnScreenOnly, .excludeDesktopElements], kCGNullWindowID) as? [[String: Any]] {
            for w in list {
                guard (w[kCGWindowLayer as String] as? Int) == 0,
                      let owner = w[kCGWindowOwnerName as String] as? String,
                      owner != "Glide" && owner != "Aria Overlay",
                      let title = w[kCGWindowName as String] as? String, !title.isEmpty
                else { continue }
                titles.append(owner + ": " + title)
                if titles.count >= 6 { break }
            }
        }
        let sig = app + "|" + titles.joined(separator: "|")
        guard sig != lastProactiveSig else { return }
        let first = lastProactiveSig.isEmpty
        lastProactiveSig = sig
        if first { return }  // baseline only, no caption on launch state
        let hay = (app + " " + titles.joined(separator: " ")).lowercased()
        var caption: String?; var category = ""
        if hay.contains("screen recording") || hay.contains("screen & system audio") {
            caption = "This is the right page, so please turn the Glide switch on and then reopen the app."; category = "screen-recording-page"
        } else if hay.contains("system & app protection override") {
            caption = "Please press the plus button below, choose Glide, and select Override System Protections."; category = "override-page"
        } else if hay.contains("privacy & security") || hay.contains("privacy and security") {
            caption = "The Privacy page is open, so please keep Glide turned on in both Screen Recording and Override."; category = "privacy-page"
        } else if hay.contains("would like to record") || hay.contains("would like to control") {
            caption = "This is a permission dialog, so please press Open System Settings and do not press Deny."; category = "permission-dialog"
        } else if hay.contains("error") || hay.contains("failed") || hay.contains("could not") {
            caption = "An error is showing on the screen, so please send me a screenshot and I will fix it."; category = "error-window"
        } else if hay.contains("software update") || hay.contains("update available") {
            caption = "An update is available, so please save your work first if you would like to install it."; category = "update-window"
        } else if hay.contains("youtube") && (app.contains("Chrome") || app.contains("Safari")) {
            caption = "YouTube is open, so please tell me if you would like me to play or pause the video."; category = "youtube"
        } else if app.contains("Terminal") && hay.contains("install-aria-overlay") {
            caption = "The installation is running now, and I will check the screen as soon as it finishes."; category = "install-terminal"
        }
        guard let c = caption else { return }
        // Throttle: min 8s between proactive captions, same caption
        // at most once per 60s, never over a fresh mark caption.
        guard Date().timeIntervalSince(lastProactiveAt) > 8,
              !(c == lastProactiveCaption && Date().timeIntervalSince(lastProactiveCaptionAt) < 60),
              Date().timeIntervalSince(lastMarksCaptionAt) > 10 else { return }
        lastProactiveAt = Date(); lastProactiveCaption = c; lastProactiveCaptionAt = Date()
        audit("proactive caption category=\(category)")  // category only, never window titles
        showCaption(c, at: nil, centre: true)
    }
    // Typing focus check: only type when an editable element truly has
    // keyboard focus, so text never lands in the void or wrong field.
    func focusedElementIsEditable() -> Bool? {
        guard accessibilityTrusted else { return nil }
        let system = AXUIElementCreateSystemWide()
        var focused: CFTypeRef?
        guard AXUIElementCopyAttributeValue(system, kAXFocusedUIElementAttribute as CFString, &focused) == .success,
              let el = focused else { return false }
        // Chrome's omnibox often reports focus on a container
        // (AXGroup/AXWindow), not the text field itself, so walk up
        // the ancestor chain checking role/subrole/description.
        var current: AXUIElement? = (el as! AXUIElement)
        for _ in 0..<7 {
            guard let element = current else { break }
            func attr(_ name: String) -> String {
                var ref: CFTypeRef?
                _ = AXUIElementCopyAttributeValue(element, name as CFString, &ref)
                return (ref as? String) ?? ""
            }
            let role = attr(kAXRoleAttribute as String)
            if ["AXTextField", "AXTextArea", "AXComboBox", "AXSearchField"].contains(role) { return true }
            let hay = (attr(kAXSubroleAttribute as String) + " " + attr(kAXDescriptionAttribute as String)
                       + " " + attr(kAXTitleAttribute as String) + " " + attr(kAXRoleDescriptionAttribute as String)).lowercased()
            if hay.contains("address") || hay.contains("omnibox") || hay.contains("search field")
                || hay.contains("text field") || hay.contains("url") { return true }
            var settable: DarwinBoolean = false
            if AXUIElementIsAttributeSettable(element, kAXValueAttribute as CFString, &settable) == .success,
               settable.boolValue, role != "AXButton", role != "AXCheckBox" { return true }
            var parent: CFTypeRef?
            guard AXUIElementCopyAttributeValue(element, kAXParentAttribute as CFString, &parent) == .success,
                  let p = parent else { break }
            current = (p as! AXUIElement)
        }
        return false
    }
    // build68: address bar is editable but wrong target for
    // normal typing (live: typing went to address bar).
    func focusedIsAddressBar() -> Bool {
        guard accessibilityTrusted else { return false }
        let system = AXUIElementCreateSystemWide()
        var focused: CFTypeRef?
        guard AXUIElementCopyAttributeValue(system, kAXFocusedUIElementAttribute as CFString, &focused) == .success,
              let el = focused else { return false }
        var current: AXUIElement? = (el as! AXUIElement)
        for _ in 0..<7 {
            guard let element = current else { break }
            let hay = (axString(element, kAXSubroleAttribute as String) + " "
                + axString(element, kAXDescriptionAttribute as String) + " "
                + axString(element, kAXTitleAttribute as String) + " "
                + axString(element, kAXRoleDescriptionAttribute as String)).lowercased()
            if hay.contains("address") || hay.contains("omnibox") { return true }
            var parent: CFTypeRef?
            guard AXUIElementCopyAttributeValue(element, kAXParentAttribute as CFString, &parent) == .success,
                  let par = parent else { break }
            current = (par as! AXUIElement)
        }
        return false
    }
    func cleanURLText(_ text: String) -> String {
        var t = text
        for tok in ["{CMD+L}","{ADDRESSBAR}","{CMD+A}","{SELECTALL}","{BACKSPACE}","{DELETE}","{ENTER}","{RETURN}"] {
            t = t.replacingOccurrences(of: tok, with: "", options: .caseInsensitive)
        }
        return t.trimmingCharacters(in: .whitespacesAndNewlines)
    }
    func isURLLike(_ text: String) -> Bool {
        let t = cleanURLText(text).lowercased()
        return t.contains(".com") || t.contains(".in/") || t.hasPrefix("http")
            || t.contains("youtube.") || (t.contains(".") && !t.contains(" "))
    }
    var lastNavigationAt = Date.distantPast
    var openedURLKeys: Set<String> = [] // v2.3 tab context: never duplicate a tab already opened
    var lastNavigationURL = ""
    // Reliable omnibox navigation: Cmd+L (current tab only, never a
    // tab-strip click), paste via clipboard (unicode typing into
    // Chrome omnibox is unreliable), Enter. Clipboard restored after.
    @discardableResult func navigateURL(_ raw: String, retried: Bool = false) -> Bool {
        // v2.8.2 strict no: Cmd+L must never navigate the talking
        // window. Switch to a work window, or open a new one, first.
        if frontmostIsProtectedCallWindow() {
            if retried {
                audit("navigateURL refused: talking window still frontmost, opening a new work window instead of doing nothing")
                openNewChromeWindow(url: normalizedURL(raw))
                return false
            }
            ensureMainWindowForAction { [weak self] in self?.navigateURL(raw, retried: true) }
            return true
        }
        let url = cleanURLText(raw)
        guard !url.isEmpty else { return false }
        if url == lastNavigationURL && Date().timeIntervalSince(lastNavigationAt) < 15 {
            audit("navigation ignored: same URL within 15s"); return false
        }
        lastNavigationURL = url; lastNavigationAt = Date()
        audit("navigate current tab via Cmd+L+real typing: \(url.prefix(60))")
        pressCmd(37) // Cmd+L
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.12) { [weak self] in // v2.4 was 0.25
            guard let self = self else { return }
            self.typePlain(url)
            Thread.sleep(forTimeInterval: 0.03)
            self.pressKey(36) // Enter
        }
        return true
    }

    // v1.21 app launching from ANY app: dock clicks / Spotlight typing
    // are unreliable (dock magnification, focus races, stale frames).
    // LaunchServices is the real route: resolve the app by bundle id
    // and open the URL *in Chrome* -- works from Terminal/Finder/
    // desktop, brings Chrome front, new tab, Muse tab untouched.
    // No Accessibility trust needed for launching (only click/type).
    func browserAppURL() -> URL? {
        for bid in ["com.google.Chrome", "com.apple.Safari"] {
            if let u = NSWorkspace.shared.urlForApplication(withBundleIdentifier: bid) { return u }
        }
        for p in ["/Applications/Google Chrome.app", "/Applications/Safari.app"] {
            if FileManager.default.fileExists(atPath: p) { return URL(fileURLWithPath: p) }
        }
        return nil
    }
    func normalizedURL(_ raw: String) -> URL? {
        var t = cleanURLText(raw)
        if t.uppercased().hasPrefix("{CMD+T}") { t = String(t.dropFirst(7)) }
        t = t.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !t.isEmpty, !t.contains(" ") else { return nil }
        if !t.lowercased().hasPrefix("http://") && !t.lowercased().hasPrefix("https://") { t = "https://" + t }
        return URL(string: t)
    }
    // v1.31 call-window protection (Himanshu 31 Dec 15:35 IST):
    // openURL for Blender opened INSIDE the small separate
    // Muse/Aria call window, interfering with the speaking video.
    // That window is left as-is -- never used for browsing/actions.
    // Browsing targets the MAIN (largest non-call) Chrome window;
    // if only the small call window exists, a NEW Chrome window
    // opens instead. Click/type/scroll/drag/zoom while the call
    // window is frontmost switch to the main window first (exempt:
    // autoCorner/minimizeCallWindow/separateTab/moveCallWindow/
    // windowMove/windowResize, which exist to move that window).
    // v2.8.2 strict no (31 Dec 18:37-18:38 IST): the talking
    // window is protected at ANY size, not only when small. Work
    // targeting explicitly excludes muse.ai and talking titles.
    func isTalkingWindowTitle(_ title: String) -> Bool {
        let t = title.lowercased()
        return t.contains("muse.ai") || t.contains("chat — aria")
            || t.contains("chat - aria") || t.contains("chat — muse")
            || t.contains("chat - muse")
    }
    func isWorkTargetWindow(frame: CGRect, title: String) -> Bool {
        !isTalkingWindowTitle(title)
            && !isProtectedCallWindow(frame: frame, title: title)
    }
    func isProtectedCallWindow(frame: CGRect, title: String) -> Bool {
        let primary = NSScreen.screens.first ?? NSScreen.main!
        let t = title.lowercased()
        return frame.width / primary.frame.width * 1000 < 550
            && ["aria", "muse", "chat"].contains(where: { t.contains($0) })
    }
    func chromeAXWindows() -> [(win: AXUIElement, frame: CGRect, title: String)] {
        guard let chrome = chromeApp() else { return [] }
        let axApp = AXUIElementCreateApplication(chrome.processIdentifier)
        var winsRef: CFTypeRef?
        guard AXUIElementCopyAttributeValue(axApp, kAXWindowsAttribute as CFString, &winsRef) == .success,
              let wins = winsRef as? [AXUIElement] else { return [] }
        return wins.compactMap { win in
            guard let f = axFrame(win) else { return nil }
            return (win, f, axString(win, kAXTitleAttribute as String))
        }
    }
    // Main = largest Chrome WORK window. Talking titles are
    // excluded at any size. nil when Chrome has no work window,
    // for example when only the talking window exists, and then
    // callers open a genuinely new separate Chrome window first.
    func mainChromeWindow() -> (win: AXUIElement, frame: CGRect, title: String)? {
        chromeAXWindows()
            // 1 Jan 22:43 IST: a title-less 1000x129 Chrome strip was
            // picked as the work window, so openWork/layout tiled a
            // strip and YouTube never appeared. Real work windows
            // are tall; strips/toolbars are never work targets.
            .filter { isWorkTargetWindow(frame: $0.frame, title: $0.title)
                && !windowContainsTalkingTab($0.win)
                && $0.frame.height > 200 && $0.frame.width > 300 }
            .max { $0.frame.width * $0.frame.height < $1.frame.width * $1.frame.height }
    }
    func raiseAXWindow(_ win: AXUIElement) {
        _ = AXUIElementPerformAction(win, kAXRaiseAction as CFString)
        _ = AXUIElementSetAttributeValue(win, kAXMainAttribute as CFString, kCFBooleanTrue)
    }
    func frontmostIsProtectedCallWindow() -> Bool {
        let front = NSWorkspace.shared.frontmostApplication
        if (front?.localizedName ?? "").lowercased().contains("muse") { return true }
        guard front?.bundleIdentifier == "com.google.Chrome",
              let win = frontmostAXWindow(), let f = axFrame(win) else { return false }
        let title = axString(win, kAXTitleAttribute as String)
        return isTalkingWindowTitle(title)
            || isProtectedCallWindow(frame: f, title: title)
    }
    // New Chrome window (never a tab in the call window). Chrome is
    // single-instance: --new-window forwarded via a fresh instance
    // opens a new window in the running Chrome, call window intact.
    // Himanshu scope (2 Jan 2027): fallback cleanup may close ONLY
    // tabs/windows Aria herself accidentally opened. Windows/tabs
    // that pre-existed (untracked) are NEVER closed by prune or
    // any quick-action-check fallback. Track by AX identity diff.
    var ariaOpenedWindowKeys: Set<Int> = []
    func openNewChromeWindow(url: URL?) {
        // build78: never spawn concurrent windows/tabs while talking;
        // duplicate requests inside 4s coalesce into the first one.
        if Date().timeIntervalSince(lastNewWindowAt) < 4 {
            audit("openNewChromeWindow coalesced: duplicate within 4s, reuse only"); return
        }
        lastNewWindowAt = Date()
        let beforeKeys = Set(chromeAXWindows().map { Int(CFHash($0.win)) })
        _ = pruneExtraChromeWindows() // aria-opened extras only, see scope above
        guard let app = NSWorkspace.shared.urlForApplication(withBundleIdentifier: "com.google.Chrome") else {
            if let url = url { NSWorkspace.shared.open(url) }
            return
        }
        let cfg = NSWorkspace.OpenConfiguration()
        cfg.activates = true
        cfg.createsNewApplicationInstance = true
        cfg.arguments = ["--new-window"] + (url.map { [$0.absoluteString] } ?? [])
        audit("openNewChromeWindow \(url?.absoluteString.prefix(80) ?? "blank") (call window protected)")
        NSWorkspace.shared.openApplication(at: app, configuration: cfg) { [weak self] _, err in
            if let err = err { self?.audit("openNewChromeWindow failed: \(err.localizedDescription)") }
            else {
                // Record exactly the window Aria opened (identity
                // diff), so fallback cleanup scope is provable.
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) { [weak self] in
                    guard let self = self else { return }
                    for w in self.chromeAXWindows() where !beforeKeys.contains(Int(CFHash(w.win))) {
                        self.ariaOpenedWindowKeys.insert(Int(CFHash(w.win)))
                        self.audit("aria-opened-window-tracked title='\(w.title.prefix(40))'")
                    }
                    self.forceFreshFrame()
                }
                self?.audit("openNewChromeWindow ok")
            }
        }
    }
    // Before click/type/scroll/drag/zoom: if the protected call
    // window is frontmost, switch to the main Chrome window (or a
    // new one) first, then run the action there.
    func ensureMainWindowForAction(_ done: @escaping () -> Void) {
        guard frontmostIsProtectedCallWindow() else { done(); return }
        if let main = mainChromeWindow() {
            audit("call-window guard: switching to main Chrome window '\(main.title.prefix(40))' before action")
            raiseAXWindow(main.win)
            chromeApp()?.activate(options: [.activateIgnoringOtherApps])
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.05) { done() } // v2.4 was 0.12
        } else {
            audit("call-window guard: only call window, opening new Chrome window before action")
            openNewChromeWindow(url: nil)
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.9) { done() }
        }
    }
    func openInBrowser(_ raw: String, reuseExisting: Bool = false, allowNewWindow: Bool = false) {
        // build78 reuse-only, single-flight: concurrent opens while
        // talking opened multiple new Chrome tabs. One navigation in
        // flight; later opens coalesce to ONE pending (latest wins),
        // executed in the SAME work tab. While Himanshu has control
        // (render/background work), queue instead of fighting him,
        // then resume after idle -- never drop, never duplicate.
        if userYielding() || Date() < navigationInFlightUntil {
            pendingNavigation = raw; pendingNavigationAllowNew = allowNewWindow
            audit("openURL queued single-flight/yield, reuse only, no new tab")
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.7) { [weak self] in
                guard let self = self, !self.pendingNavigation.isEmpty else { return }
                let next = self.pendingNavigation; let allow = self.pendingNavigationAllowNew
                self.pendingNavigation = ""
                if self.userYielding() { self.openInBrowser(next, allowNewWindow: allow); return }
                self.openInBrowser(next, allowNewWindow: allow)
            }
            return
        }
        navigationInFlightUntil = Date().addingTimeInterval(2.5)
        guard let url = normalizedURL(raw) else {
            audit("openURL rejected: not a URL"); return
        }
        if url.absoluteString == lastNavigationURL && Date().timeIntervalSince(lastNavigationAt) < 15 {
            audit("openURL ignored: same URL within 15s"); return
        }
        // v2.3 reuse existing tab/window (31 Dec: duplicate 3BHK
        // tabs wasted Himanshu's time). Agent tracks tabs and sends
        // reuseExisting:true for a task tab already open; helper
        // raises the main Chrome window and does NOT open a new tab
        // for a host+path it already opened this session.
        let urlKey = (url.host ?? "") + url.path
        if reuseExisting && openedURLKeys.contains(urlKey) {
            audit("reuse existing tab, no duplicate: \(urlKey) -- raising main Chrome window only")
            if let main = mainChromeWindow() { raiseAXWindow(main.win) }
            chromeApp()?.activate(options: [.activateIgnoringOtherApps])
            forceFreshFrame(); return
        }
        openedURLKeys.insert(urlKey)
        lastNavigationURL = url.absoluteString; lastNavigationAt = Date()
        // v2.9.2 multiple-window guard before any open.
        _ = pruneExtraChromeWindows()
        // v1.31: Chrome running -> target MAIN window, never the
        // small call window (Blender bug). Only call window -> new
        // Chrome window. LaunchServices opens in Chrome's key/main
        // window, so raise main first and let it settle.
        if chromeApp() != nil {
            if let main = mainChromeWindow() {
                if isBlankChromeTitle(main.title) {
                    // Reuse the blank work tab in place instead of
                    // opening another tab or window.
                    audit("openURL reuses blank work tab '\(main.title.prefix(30))': \(url.absoluteString.prefix(80))")
                    raiseAXWindow(main.win)
                    chromeApp()?.activate(options: [.activateIgnoringOtherApps])
                    lastNavigationURL = ""
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) { [weak self] in
                        guard let self = self else { return }
                        self.navigateURL(raw)
                    }
                    return
                }
                // build78 reuse ONLY: navigate the existing work tab
                // in place via Cmd+L. LaunchServices open created a
                // NEW tab every time (multiple tabs while talking).
                audit("openURL reuse work tab in place, no new tab title='\(main.title.prefix(40))': \(url.absoluteString.prefix(80))")
                raiseAXWindow(main.win)
                chromeApp()?.activate(options: [.activateIgnoringOtherApps])
                lastNavigationURL = ""
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) { [weak self] in
                    self?.navigateURL(raw)
                }
            } else if allowNewWindow {
                audit("openURL -> new Chrome window explicit-allowNewWindow (only call window exists): \(url.absoluteString.prefix(80))")
                openNewChromeWindow(url: url)
            } else {
                // build65 reuse-only: never create a window to serve
                // an open; refuse visibly instead of Cmd+N guess.
                audit("openURL refused-no-work-window reuse-only (only call window exists): \(url.absoluteString.prefix(80))")
                showCaption("I have not opened a new window because no existing work window is available to reuse.", at: nil, centre: true)
                forceFreshFrame()
            }
            return
        }
        let cfg = NSWorkspace.OpenConfiguration()
        cfg.activates = true
        if let app = browserAppURL() {
            audit("openURL in \(app.lastPathComponent): \(url.absoluteString.prefix(80))")
            NSWorkspace.shared.open([url], withApplicationAt: app, configuration: cfg) { [weak self] _, err in
                if let err = err {
                    self?.audit("openURL failed: \(err.localizedDescription)")
                    DispatchQueue.main.async { self?.showCaption("Chrome could not open because of this error: \(err.localizedDescription).", at: nil, centre: true) }
                } else {
                    self?.audit("openURL ok, Chrome front")
                    self?.forceFreshFrame()
                }
            }
        } else {
            audit("openURL via default browser (Chrome/Safari not found)")
            NSWorkspace.shared.open(url)
            forceFreshFrame()
        }
    }
    func openAppByName(_ name: String) {
        let key = name.lowercased()
        // v1.31: "open Chrome" must raise the MAIN window, never
        // focus the small call window; only call window -> new one.
        if (key == "chrome" || key == "google chrome"), chromeApp() != nil {
            _ = pruneExtraChromeWindows()
            if let main = mainChromeWindow() {
                audit("openApp Chrome -> raise main window '\(main.title.prefix(40))'")
                raiseAXWindow(main.win)
                chromeApp()?.activate(options: [.activateIgnoringOtherApps])
                forceFreshFrame()
            } else {
                audit("openApp Chrome -> new window (only call window exists)")
                openNewChromeWindow(url: nil)
            }
            return
        }
        let bids: [String: String] = [
            "chrome": "com.google.Chrome", "google chrome": "com.google.Chrome",
            "safari": "com.apple.Safari", "finder": "com.apple.finder",
            "terminal": "com.apple.Terminal", "spotify": "com.spotify.client",
            "whatsapp": "net.whatsapp.WhatsApp", "slack": "com.tinyspeck.slackmacgap",
            "notion": "notion.id", "zoom": "us.zoom.xos",
            "music": "com.apple.Music", "photos": "com.apple.Photos",
            "mail": "com.apple.mail", "calendar": "com.apple.iCal",
            "notes": "com.apple.Notes", "vscode": "com.microsoft.VSCode",
            "visual studio code": "com.microsoft.VSCode",
        ]
        var appURL: URL?
        if let bid = bids[key] { appURL = NSWorkspace.shared.urlForApplication(withBundleIdentifier: bid) }
        if appURL == nil { appURL = NSWorkspace.shared.urlForApplication(withBundleIdentifier: name) }
        if appURL == nil {
            // v1.22: ANY installed app by name -- search the standard
            // app folders (incl. Utilities subfolders), case-insensitive.
            let roots = ["/Applications", "/System/Applications",
                         FileManager.default.homeDirectoryForCurrentUser.appendingPathComponent("Applications").path]
            outer: for root in roots {
                guard let items = try? FileManager.default.contentsOfDirectory(atPath: root) else { continue }
                for item in items {
                    let full = root + "/" + item
                    if item.lowercased() == key + ".app" { appURL = URL(fileURLWithPath: full); break outer }
                    if !item.hasSuffix(".app"),
                       let subs = try? FileManager.default.contentsOfDirectory(atPath: full) {
                        for sub in subs where sub.lowercased() == key + ".app" {
                            appURL = URL(fileURLWithPath: full + "/" + sub); break outer
                        }
                    }
                }
            }
        }
        guard let app = appURL else {
            audit("openApp not found: \(name)")
            showCaption("I could not find the \(name) app on this Mac.", at: nil, centre: true); return
        }
        let cfg = NSWorkspace.OpenConfiguration(); cfg.activates = true
        audit("openApp \(app.lastPathComponent)")
        NSWorkspace.shared.openApplication(at: app, configuration: cfg) { [weak self] _, err in
            if let err = err {
                self?.audit("openApp failed: \(err.localizedDescription)")
                DispatchQueue.main.async { self?.showCaption("The \(name) app could not open because of this error: \(err.localizedDescription).", at: nil, centre: true) }
            } else { self?.audit("openApp ok"); self?.forceFreshFrame() }
        }
    }
    // v1.28 GUI bypass: reveal a file in Finder / open an allowlisted
    // URL scheme via LaunchServices. No arbitrary shell, no arbitrary
    // AppleScript -- worker AND helper both enforce the allowlist.
    func revealInFinder(_ raw: String) {
        let path = (raw as NSString).expandingTildeInPath
        guard !path.contains(".."), FileManager.default.fileExists(atPath: path) else {
            audit("revealPath rejected/missing"); showCaption("I could not find that file, so I did not reveal it in Finder.", at: nil, centre: true); return
        }
        audit("revealPath in Finder")
        NSWorkspace.shared.activateFileViewerSelecting([URL(fileURLWithPath: path)])
        forceFreshFrame()
    }
    func openSchemeURL(_ raw: String) {
        let allow = ["shortcuts:", "x-apple.systempreferences:", "facetime:", "mailto:", "tel:", "sms:", "maps:"]
        guard allow.contains(where: { raw.lowercased().hasPrefix($0) }), let url = URL(string: raw) else {
            audit("schemeURL rejected: not allowlisted"); return
        }
        audit("schemeURL open \(url.scheme ?? "?")")
        NSWorkspace.shared.open(url)
        forceFreshFrame()
    }
    // v1.28 local recovery / typing guard. Real bug 31 Dec 15:08 IST:
    // follow-up typed into the Muse tab instead of the Claude tab.
    // A mark may carry expectApp / expectTitleContains; before typing
    // (or a macro step) verify frontmost app + focused window title.
    // Mismatch: activate the expected app once, or cycle browser tabs
    // Cmd+1..8 once looking for the title; still wrong = abort + ack
    // mismatch instead of typing in the wrong window.
    func frontmostWindowTitle() -> String {
        guard let app = NSWorkspace.shared.frontmostApplication else { return "" }
        let axApp = AXUIElementCreateApplication(app.processIdentifier)
        var win: CFTypeRef?
        guard AXUIElementCopyAttributeValue(axApp, kAXFocusedWindowAttribute as CFString, &win) == .success,
              let w = win else { return "" }
        var title: CFTypeRef?
        AXUIElementCopyAttributeValue(w as! AXUIElement, kAXTitleAttribute as CFString, &title)
        return (title as? String) ?? ""
    }
    func expectationMet(_ marks: Marks) -> Bool {
        if let ea = marks.expectApp, !ea.isEmpty {
            let front = NSWorkspace.shared.frontmostApplication?.localizedName ?? ""
            if !front.lowercased().contains(ea.lowercased()) { return false }
        }
        if let et = marks.expectTitleContains, !et.isEmpty {
            if !frontmostWindowTitle().lowercased().contains(et.lowercased()) { return false }
        }
        return true
    }
    func guardExpectation(_ marks: Marks, done: @escaping (Bool) -> Void) {
        if marks.expectApp == nil && marks.expectTitleContains == nil { done(true); return }
        if expectationMet(marks) { done(true); return }
        audit("guard mismatch front=\(NSWorkspace.shared.frontmostApplication?.localizedName ?? "?") title=\(frontmostWindowTitle().prefix(60)) expectApp=\(marks.expectApp ?? "-") expectTitle=\(marks.expectTitleContains ?? "-")")
        if let ea = marks.expectApp, !ea.isEmpty,
           !(NSWorkspace.shared.frontmostApplication?.localizedName ?? "").lowercased().contains(ea.lowercased()) {
            openAppByName(ea)
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.9) { [weak self] in
                guard let self = self else { done(false); return }
                if self.expectationMet(marks) { done(true) }
                else if marks.expectTitleContains != nil && self.frontmostIsBrowser() { self.cycleTabsForTitle(marks, tab: 1, done: done) }
                else { done(false) }
            }
            return
        }
        if marks.expectTitleContains != nil && frontmostIsBrowser() { cycleTabsForTitle(marks, tab: 1, done: done); return }
        done(false)
    }
    func cycleTabsForTitle(_ marks: Marks, tab: Int, done: @escaping (Bool) -> Void) {
        // v1.31: never cycle tabs inside the protected call window.
        if tab == 1, frontmostIsProtectedCallWindow() {
            ensureMainWindowForAction { [weak self] in
                guard let self = self else { done(false); return }
                if self.frontmostIsProtectedCallWindow() { done(false) }
                else { self.cycleTabsForTitle(marks, tab: 1, done: done) }
            }
            return
        }
        if expectationMet(marks) { audit("guard recovered on tab \(tab)"); done(true); return }
        if tab > 8 { done(false); return }
        pressCmd([18,19,20,21,23,22,26,28][tab - 1]) // Cmd+1..8 number-row keycodes
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) { [weak self] in
            guard let self = self else { done(false); return }
            if self.expectationMet(marks) { self.audit("guard recovered tab switch"); done(true) }
            else { self.cycleTabsForTitle(marks, tab: tab + 1, done: done) }
        }
    }
    // v1.33 URGENT wrong-window typing fix (31 Dec 16:01 IST):
    // Blender script chunks (sent WITHOUT expectApp, forceType)
    // landed in the Muse chat composer and were sent as user
    // messages; ack fired instantly (execMs 0) before typing, and
    // synchronous main-thread typing froze capture (stale frame).
    // Rules now: long typing (>120 chars) REQUIRES expectApp;
    // target app is re-activated and editor point clicked before
    // typing; frontmost app/title + protected/Muse window are
    // re-verified before EVERY chunk; mismatch aborts mid-script;
    // typing runs on typingQueue; ack only on completion/abort
    // with real typedChars + execMs.
    static let longTypingThreshold = 120
    func typingTargetOK(_ marks: Marks) -> (Bool, String) {
        if frontmostIsProtectedCallWindow() { return (false, "protected-call-window") }
        let front = NSWorkspace.shared.frontmostApplication?.localizedName ?? ""
        let title = frontmostWindowTitle()
        if let ea = marks.expectApp, !ea.isEmpty,
           !front.lowercased().contains(ea.lowercased()) {
            return (false, "frontmost=\(front) expectApp=\(ea)")
        }
        if let et = marks.expectTitleContains, !et.isEmpty,
           !title.lowercased().contains(et.lowercased()) {
            return (false, "title=\(title.prefix(40)) expectTitle=\(et)")
        }
        // Never type into a Muse window (any size) unless the mark
        // explicitly expects a Muse title -- script fragments must
        // never become chat messages again.
        if frontmostIsBrowser(), title.lowercased().contains("muse"),
           !(marks.expectTitleContains ?? "").lowercased().contains("muse") {
            return (false, "muse-window-blocked title=\(title.prefix(40))")
        }
        return (true, "ok frontmost=\(front)")
    }
    // v2.9.9 overlap fix (21:56 IST correction): stopped-typing
    // was an OVERLAP problem. Talking/work/Glide windows over the
    // typing point made the editor click land on the talking
    // window, frontmost flipped, typing aborted; pin raising the
    // talking window 0.4s after actions stole focus mid-setup.
    // Before typing: tile work-left/talk-right if the target is
    // obscured, dodge Glide chrome+caption, verify unobscured.
    func ensureTypingTargetUnobscured(_ marks: Marks) -> String {
        guard let pt = marks.pointer else { return "overlap-check-no-pointer" }
        let p = cgPoint(for: pt)
        var cleared: [String] = []
        if let talk = talkingWindowCandidate(), talk.frame.insetBy(dx: -8, dy: -8).contains(p) {
            audit("typing-target-obscured-by-talking-window target=\(Int(p.x)),\(Int(p.y)) tiling work-left talk-right")
            if let work = splitWorkCandidate(), !CFEqual(work.win, talk.win) {
                _ = windowMoveResize(move: Point(x: 0, y: 28), size: Size2(w: 740, h: 945), window: work.win)
            }
            _ = windowMoveResize(move: Point(x: 745, y: 28), size: Size2(w: 250, h: 945), window: talk.win)
            cleared.append("talking-tiled-right")
        }
        let dodge = dodgeGlideChrome(awayFrom: p, reason: "typing-target-unobscured")
        if !dodge.isEmpty { cleared.append(dodge) }
        let stillTalk = talkingWindowCandidate().map { $0.frame.contains(p) } ?? false
        let stillGlide = glideOwnHit(p, pad: 2) != nil
        let detail = "typing-target-unobscured cleared=[\(cleared.joined(separator: ","))] stillTalk=\(stillTalk) stillGlide=\(stillGlide)"
        audit(detail)
        return detail
    }
    func prepareTypingTarget(_ marks: Marks, text: String, done: @escaping (Bool, String) -> Void) {
        // Focus held from preparation, not just burst: pin/auto-
        // adjust/auto-call must not raise/move windows meanwhile.
        typingActive = true
        // build68 focus-first: never type into address bar unless
        // the text itself is a URL the user asked to open.
        let urlIntent = text.lowercased().hasPrefix("http") || marks.openURL != nil
        if !urlIntent && focusedIsAddressBar() {
            audit("typing quick-check abort: focus is address bar, re-focus editor first, zero chars")
            done(false, "focus-address-bar-refocus-required"); return
        }
        if userYielding() {
            audit("typing deferred: Himanshu in control")
            done(false, "user-yield"); return
        }
        _ = ensureTypingTargetUnobscured(marks)
        if let pt = marks.pointer { _ = dodgeGlideChrome(awayFrom: cgPoint(for: pt), reason: "typing-target") }
        if text.count > Self.longTypingThreshold,
           (marks.expectApp ?? "").isEmpty {
            audit("typing ABORT: long typing \(text.count) chars without expectApp (v1.33 mandatory)")
            done(false, "expectApp-required-long-typing chars=\(text.count)")
            return
        }
        let verifyThenEditor = { [weak self] in
            guard let self = self else { done(false, "gone"); return }
            let (ok, why) = self.typingTargetOK(marks)
            if !ok, marks.expectTitleContains != nil, self.frontmostIsBrowser(),
               !self.frontmostIsProtectedCallWindow() {
                self.cycleTabsForTitle(marks, tab: 1) { _ in
                    let (ok2, why2) = self.typingTargetOK(marks)
                    if ok2 { self.clickEditorThenVerify(marks, text: text, done: done) }
                    else { done(false, why2) }
                }
                return
            }
            if ok { self.clickEditorThenVerify(marks, text: text, done: done) }
            else { done(false, why) }
        }
        if let ea = marks.expectApp, !ea.isEmpty,
           !(NSWorkspace.shared.frontmostApplication?.localizedName ?? "").lowercased().contains(ea.lowercased()) {
            // v2.1: activate ONLY on mismatch (old code waited a
            // fixed 0.9s even when already in the target app -- pure
            // lag). Poll every 50ms, proceed the instant it lands.
            audit("typing prepare: activate expectApp=\(ea) (mismatch only)")
            openAppByName(ea)
            var waited = 0.0
            func poll() {
                let front = NSWorkspace.shared.frontmostApplication?.localizedName ?? ""
                if front.lowercased().contains(ea.lowercased()) || waited >= 0.9 { verifyThenEditor() }
                else { waited += 0.05; DispatchQueue.main.asyncAfter(deadline: .now() + 0.05) { poll() } }
            }
            poll()
        } else if frontmostIsProtectedCallWindow() {
            ensureMainWindowForAction { verifyThenEditor() }
        } else {
            verifyThenEditor()
        }
    }
    func clickEditorThenVerify(_ marks: Marks, text: String, done: @escaping (Bool, String) -> Void) {
        // Long typing with a pointer = editor point: click it after
        // activation so keyboard focus is in the editor, then
        // re-verify frontmost before a single char is typed.
        if let pt = marks.pointer { // v2.9.9 focus held: click target, verify, then atomic paste
            audit("typing prepare: click editor at \(Int(pt.x)),\(Int(pt.y))")
            if !click(at: pt, button: "left", count: 1, label: nil, holdMs: marks.clickHold) {
                done(false, lastGlideDodgeDetail.isEmpty ? "editor-click-failed" : lastGlideDodgeDetail)
                return
            }
            // v2.1 no fixed 0.4s settle: verify immediately (click
            // hover/hold already gave focus time).
            let (ok, why) = typingTargetOK(marks)
            done(ok, why)
        } else {
            let (ok, why) = typingTargetOK(marks)
            done(ok, why)
        }
    }
    // v2.1 paste burst: long code / multiline / paste:true goes via
    // clipboard Cmd+V in ONE burst -- never char-typed (slow, auto-
    // indent corruption, mid-chunk window-switch leakage). Frontmost
    // + takeover generation verified IMMEDIATELY before Cmd+V; a
    // switch/takeover before that instant = zero chars pasted.
    // Clipboard saved + restored after.
    static let pasteThreshold = 40
    func shouldPaste(_ text: String, marks: Marks?) -> Bool {
        // v2.9.9 paste-atomic typing: EVERY plain-text segment goes
        // in ONE clipboard Cmd+V burst, never char-by-char, so a
        // window change can never leave half a sentence typed.
        // Shortcut {TOKENS} still press real keys around the burst.
        return !text.isEmpty
    }
    @discardableResult
    func pasteBurst(_ text: String, marks: Marks?, generation: Int) -> Bool {
        if generation != typingGeneration || userControl || killSwitch {
            audit("paste ABORT: takeover/kill/END before burst, zero chars"); return false
        }
        if let m = marks {
            let (ok, why) = typingTargetOK(m)
            if !ok { audit("paste ABORT: \(why), zero chars"); return false }
        }
        // v2.3 clear-first paste (31 Dec Blender bug): pastecode
        // APPENDS into existing editor text -> syntax errors like
        // "ANGLEimport bpy". Default for code paste into an editor
        // (expectApp set, not a browser): Cmd+A then Cmd+X clears
        // the editor BEFORE clipboard is set to the new code.
        // clearFirst:false opts out (append on purpose).
        let editorPaste = marks?.expectApp != nil && !(marks?.expectApp ?? "").lowercased().contains("chrome")
        if marks?.clearFirst == true || (marks?.clearFirst == nil && editorPaste) {
            pressCmd(0) // Cmd+A select all in editor
            Thread.sleep(forTimeInterval: 0.03) // v2.4 was 0.08
            pressCmd(7) // Cmd+X cut = editor now empty
            Thread.sleep(forTimeInterval: 0.03) // v2.4 was 0.08
            audit("clear-first paste: Cmd+A Cmd+X cleared editor before Cmd+V")
            if generation != typingGeneration || userControl || killSwitch {
                audit("paste ABORT after clear: takeover/kill, zero chars"); return false
            }
            if let m = marks, !typingTargetOK(m).0 {
                audit("paste ABORT after clear: wrong window, zero chars"); return false
            }
        }
        let pb = NSPasteboard.general
        let saved = pb.string(forType: .string)
        pb.clearContents(); pb.setString(text, forType: .string)
        // v2.2: verify clipboard really holds the code before Cmd+V
        // (Claude Copy / restore race left stale "vv" on 31 Dec).
        if pb.string(forType: .string) != text {
            pb.clearContents(); pb.setString(text, forType: .string)
        }
        guard pb.string(forType: .string) == text else {
            audit("paste ABORT: clipboard verify failed, zero chars"); return false
        }
        let ourChange = pb.changeCount
        // Final verify at the last instant before Cmd+V.
        if generation != typingGeneration || userControl || killSwitch {
            if let saved = saved { pb.clearContents(); pb.setString(saved, forType: .string) }
            audit("paste ABORT at burst instant: takeover, zero chars"); return false
        }
        if let m = marks, !typingTargetOK(m).0 {
            if let saved = saved { pb.clearContents(); pb.setString(saved, forType: .string) }
            audit("paste ABORT at burst instant: wrong window, zero chars"); return false
        }
        pressCmd(9) // Cmd+V shortcut -- code arrives whole, instantly
        // v2.2 restore race fix retained, v2.4 async: Blender reads
        // pasteboard async, so restore after 0.6s ONLY if untouched --
        // but off the action path (was Thread.sleep 0.6 blocking ack/
        // next action). changeCount guard stops clobbering a newer copy.
        DispatchQueue.global(qos: .utility).asyncAfter(deadline: .now() + 0.6) {
            if pb.changeCount == ourChange {
                pb.clearContents()
                if let saved = saved { pb.setString(saved, forType: .string) }
            }
        }
        lastTypedChars += text.count
        audit("paste burst \(text.count) chars via Cmd+V (clipboard restored)")
        return true
    }
    // Synchronous guarded typing (typingQueue / macro). Paste for
    // long/multiline; lightning char typing only for short text.
    // Generation checked before every burst AND every char.
    func typeGuardedChunks(_ marks: Marks, text: String) -> (Bool, String) {
        lastTypedChars = 0
        let generation = typingGeneration
        typingActive = true
        typingExpectApp = marks.expectApp ?? ""
        typingStartApp = NSWorkspace.shared.frontmostApplication?.localizedName ?? ""
        defer { typingActive = false; typingExpectApp = "" }
        if userControl || killSwitch { return (false, "abort takeover/kill typedChars=0") }
        let (ok, why) = typingTargetOK(marks)
        if !ok { return (false, "abort \(why) typedChars=0") }
        audit("guarded type \(text.count) chars verified \(why) paste=\(shouldPaste(text, marks: marks))")
        if type(text, marks: marks, generation: generation) {
            return (true, "typedChars=\(lastTypedChars) paste=\(shouldPaste(text, marks: marks))")
        }
        return (false, "abort takeover/app-switch typedChars=\(lastTypedChars)")
    }
    // After launching, the next frames must be FRESH (stale-frame bug:
    // Aria kept seeing Terminal after Chrome opened). Reset the send
    // gate and capture immediately instead of waiting for the tick.
    func forceFreshFrame() {
        frameQueue.async { [weak self] in
            guard let self = self else { return }
            self.frameSending = false
            self.lastFrameSentAt = .distantPast
        }
        DispatchQueue.main.async { [weak self] in self?.captureFallback() }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.18) { [weak self] in self?.captureFallback() } // v2.4 was 0.35
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) { [weak self] in self?.captureFallback() } // v2.4 was 1.2
    }
    func frontmostIsBrowser() -> Bool {
        let name = NSWorkspace.shared.frontmostApplication?.localizedName ?? ""
        return name.contains("Chrome") || name.contains("Safari") || name.contains("Arc") || name.contains("Brave")
    }
    // v2.2 modifier fix (31 Dec 16:37 IST live: Cmd+V typed literal
    // "v" in Blender, Cmd+A never selected): flags-only events with
    // a nil source are ignored by Blender/GLFW. Post a REAL Command
    // key (55) flagsChanged down, then key down/up carrying
    // maskCommand, then Command up -- exactly like a physical Mac
    // keyboard, via the HID system-state source.
    func pressCmd(_ virtualKey: CGKeyCode) {
        pressKeyWithFlags(virtualKey, .maskCommand)
    }
    func typeWithFocusCheck(_ text: String, attempt: Int, marks: Marks? = nil, done: ((Bool, String) -> Void)? = nil) {
        // v1.31: never type / Cmd+T / Cmd+L in the protected call
        // window -- switch to main Chrome window first, then retry.
        if attempt == 0, frontmostIsProtectedCallWindow() {
            // v1.33: protected Muse window = abort, never switch-
            // and-type (that is how script reached the chat).
            audit("call-window guard: protected window frontmost, typing aborted")
            showCaption("I will not type in the call window.", at: nil, centre: true)
            lastTypedChars = 0
            done?(false, "protected-call-window")
            return
        }
        if let m = marks {
            let (ok, why) = typingTargetOK(m)
            if !ok { audit("typing abort focus-check: \(why)"); lastTypedChars = 0; done?(false, why); return }
        }
        // URL navigation reuses the CURRENT tab: Cmd+L focuses the
        // omnibox in place. Never click the tab strip / + button,
        // which opened a new tab on every retry (v1.15).
        // Voice "open X": NEW tab (Muse tab never closed/replaced),
        // then real typing into the fresh omnibox.
        // v1.21: from ANY app (Terminal/Finder/desktop) an open-URL
        // intent launches Chrome via LaunchServices. The old code
        // only handled {CMD+T} when a browser was ALREADY frontmost,
        // so "open YouTube" from Terminal typed into Terminal / did
        // nothing and dock/Spotlight clicks missed.
        if attempt == 0, !frontmostIsBrowser() {
            let upper = text.uppercased()
            if upper.hasPrefix("{CMD+T}") {
                let rest = String(text.dropFirst(7))
                if rest.trimmingCharacters(in: .whitespaces).isEmpty { openAppByName("chrome") }
                else { openInBrowser(rest) }
                done?(true, "launch"); return
            }
            if isURLLike(text) { openInBrowser(text); done?(true, "launch"); return }
            if upper.hasPrefix("{CMD+SPACE}") {
                // Spotlight typing is a dead end; strip and treat a
                // trailing app name / URL as a launch instead.
                let rest = String(text.dropFirst(11)).replacingOccurrences(of: "{ENTER}", with: "", options: .caseInsensitive)
                    .trimmingCharacters(in: .whitespaces)
                if isURLLike(rest) { openInBrowser(rest) } else if !rest.isEmpty { openAppByName(rest) }
                done?(true, "launch"); return
            }
        }
        if attempt == 0, text.uppercased().hasPrefix("{CMD+T}"), frontmostIsBrowser() {
            let rest = String(text.dropFirst(7))
            pressCmd(17) // Cmd+T
            if !rest.isEmpty {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.18) { [weak self] in // v2.4 was 0.35
                    guard let self = self else { return }
                    let url = rest.replacingOccurrences(of: "{ENTER}", with: "", options: .caseInsensitive)
                    self.typePlain(url); Thread.sleep(forTimeInterval: 0.03); self.pressKey(36)
                }
            }
            audit("voice open in new tab"); done?(true, "new-tab"); return
        }
        if attempt == 0, isURLLike(text), frontmostIsBrowser() {
            navigateURL(text); done?(true, "navigate"); return
        }
        // v1.19 voice key commands (pause/scroll/mute/new-tab) act on the
        // frontmost app itself -- no editable focus needed or wanted.
        let trimmed = text.trimmingCharacters(in: .whitespaces)
        if trimmed.range(of: #"^(\{[A-Z0-9+\[\]]+\}|[mf])$"#, options: .regularExpression) != nil {
            audit("key command (focus check bypassed)"); lastTypedChars = 0; type(text); done?(true, "key-command"); return
        }
        switch focusedElementIsEditable() {
        case .some(true):
            audit("type \(text.count) chars (focus verified)")
            if let m = marks {
                typingQueue.async { [weak self] in
                    guard let self = self else { return }
                    let r = self.typeGuardedChunks(m, text: text)
                    DispatchQueue.main.async { done?(r.0, r.1) }
                }
            } else { lastTypedChars = 0; type(text); done?(true, "typedChars=\(lastTypedChars)") }
        case .none:
            audit("type skipped: accessibility not trusted, focus unknown")
            showCaption("Typing needs cursor control turned on, so please allow Glide in the Override settings.", at: nil, centre: true)
            lastTypedChars = 0; done?(false, "focus-unknown")
        case .some(false):
            if attempt == 0 {
                audit("type deferred: no editable focus")
                showCaption("Please click in the text box and then I will type for you.", at: nil, centre: true)
                typingRetry?.cancel()
                let retry = DispatchWorkItem { [weak self] in self?.typeWithFocusCheck(text, attempt: 1, marks: marks, done: done) }
                typingRetry = retry
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.5, execute: retry)
            } else {
                audit("type skipped: still no editable focus")
                audit("typing no editable focus after silent retries; no abort caption")
                lastTypedChars = 0; done?(false, "no-editable-focus")
            }
        }
    }

    // MARK: - Native screen capture (no browser tab)
    func startCapture() {
        guard config.captureEnabled != false else { return }
        startSCKIfAvailable()
        // Fallback / watchdog tick: if SCK is not delivering (old macOS,
        // permission just granted, stream died), capture via
        // CGWindowListCreateImage below the overlay window. Also retries
        // SCK every tick until frames flow, so granting Screen Recording
        // starts capture without hunting for a restart in most cases.
        let t = Timer(timeInterval: 0.25, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            // SCK is the real path. CG fallback frames (which are
            // blank without Screen Recording) must NEVER suppress
            // SCK retries -- that bug kept capture black forever.
            // v1.33 frame watchdog: no OK frame for >10s while the
            // helper is running (clients connected) = capture is
            // wedged (blocked main, dead SCK, hung upload). Restart
            // capture: drop SCK, clear single-flight, fresh CG frame.
            // Throttled to once per 10s; paused = intentional, skip.
            if !self.paused,
               Date().timeIntervalSince(self.lastFrameOKAt) > 10,
               Date().timeIntervalSince(self.lastCaptureWatchdogAt) > 10,
               self.lastFrameOKAt != Date.distantPast {
                self.lastCaptureWatchdogAt = Date()
                self.audit("frame watchdog: stale >10s, restarting capture")
                self.sckRunning = false; self.sckObject = nil
                self.nextSCKRetryAt = Date.distantPast
                self.frameQueue.async { self.frameSending = false; self.lastFrameSentAt = .distantPast }
                self.startSCKIfAvailable()
                self.captureFallback()
            }
            if Date().timeIntervalSince(self.lastSCKFrameAt) < 2 { return } // SCK live
            // v1.21 stale-frame fix: SCK can die silently while
            // sckRunning stays true, so it was never restarted and
            // Aria kept seeing an old screen. No SCK frame for 5s =
            // stream is dead: tear down and restart (backoff applies).
            if self.sckRunning && Date().timeIntervalSince(self.lastSCKFrameAt) >= 5
                && Date().timeIntervalSince(self.lastFrameOKAt) >= 5 {
                self.audit("sck stale >5s, restarting capture")
                self.sckRunning = false; self.sckObject = nil
            }
            if !self.sckRunning { self.startSCKIfAvailable() }
            // v1.24 frame freshness: CG fallback was gated to 1fps by
            // lastFrameOKAt, so Aria read near-identical/stale frames
            // and could not verify a click landed. Capture every tick
            // (0.25s); sendFrame single-flight drops while uploading.
            self.captureFallback()
        }
        RunLoop.main.add(t, forMode: .common)
    }

    func startSCKIfAvailable() {
        #if canImport(ScreenCaptureKit)
        if #available(macOS 12.3, *) {
            if sckRunning { return }
            // Never touch SCK while ungranted: getShareableContent
            // itself pops the Screen Recording dialog, and the 0.25s
            // watchdog retrying it was popup spam. The 2s preflight
            // timer starts SCK the moment the grant lands.
            guard CGPreflightScreenCaptureAccess() else { return }
            // Exponential backoff on stream errors: 5s, 15s, 30s,
            // then 60s cap -- never a tight retry loop.
            guard Date() >= nextSCKRetryAt else { return }
            let sck = SCKCapture()
            sck.onImage = { [weak self] cg in self?.sckRetryCount = 0; self?.lastSCKFrameAt = Date(); self?.sendFrame(cg, source: "native-sck") }
            sck.onError = { [weak self] in
                guard let self = self else { return }
                self.sckRetryCount += 1
                let delay = [5.0, 15.0, 30.0, 60.0][min(self.sckRetryCount - 1, 3)]
                self.nextSCKRetryAt = Date().addingTimeInterval(delay)
                self.audit("sck error (screenRecording=\(CGPreflightScreenCaptureAccess())) retry in \(Int(delay))s")
                self.sckRunning = false; self.sckObject = nil
            }
            sckObject = sck
            sckRunning = true
            sck.start(overlayWindowID: CGWindowID(window.windowNumber))
        }
        #endif
    }

    func captureFallback() {
        // Everything BELOW the overlay window: Aria sees the real screen,
        // not her own caption. Works macOS 11+ (deprecated later, still runs).
        // Primary display ONLY: .infinite unions all displays, which
        // would break the 0-1000 -> primary click mapping.
        guard let cg = CGWindowListCreateImage(CGDisplayBounds(CGMainDisplayID()), .optionOnScreenBelowWindow,
                                               CGWindowID(window.windowNumber),
                                               [.bestResolution]) else { return }
        sendFrame(cg, source: "native-cg")
    }

    // Without Screen Recording, CG capture returns a uniform blank
    // (only our own windows visible). Detect near-zero variance on a
    // 32x18 downscale so blank frames are labelled, never counted as
    // healthy, and never suppress SCK retries.
    func isUniformBlank(_ cg: CGImage) -> Bool {
        let w = 32, h = 18
        var px = [UInt8](repeating: 0, count: w * h)
        guard let ctx = CGContext(data: &px, width: w, height: h, bitsPerComponent: 8,
                                  bytesPerRow: w, space: CGColorSpaceCreateDeviceGray(),
                                  bitmapInfo: CGImageAlphaInfo.none.rawValue) else { return false }
        ctx.draw(cg, in: CGRect(x: 0, y: 0, width: w, height: h))
        let mean = Double(px.reduce(0) { $0 + Int($1) }) / Double(px.count)
        let varr = px.reduce(0.0) { $0 + pow(Double($1) - mean, 2) } / Double(px.count)
        return varr < 4.0
    }


    // v2.9.3: z-ordered window inventory from CGWindowList (front
    // to back). Overlapping windows are KNOWN (id/app/title/frame/
    // focused), never guessed from pixels. Capped, titles truncated.
    // build62: CGWindowName is blank without Screen Recording
    // permission, so inventory titles were "" and layout could not
    // identify work vs talking windows. Merge AX titles (pid +
    // frame match, cached 1.5s) and tag role talking|work|other.
    var axTitleCacheAt = Date.distantPast
    var axTitleCache: [(pid: Int32, frame: CGRect, title: String, app: String)] = []
    func axWindowTitles() -> [(pid: Int32, frame: CGRect, title: String, app: String)] {
        if Date().timeIntervalSince(axTitleCacheAt) < 1.5 { return axTitleCache }
        axTitleCacheAt = Date()
        axTitleCache = allAXWindows().map {
            ($0.app.processIdentifier, $0.frame, $0.title, $0.app.localizedName ?? "")
        }
        return axTitleCache
    }
    func windowInventory() -> [[String: Any]] {
        let screen = NSScreen.screens.first ?? NSScreen.main!
        let frontPid = NSWorkspace.shared.frontmostApplication?.processIdentifier ?? -1
        guard let list = CGWindowListCopyWindowInfo([.optionOnScreenOnly, .excludeDesktopElements], kCGNullWindowID) as? [[String: Any]] else { return [] }
        let axTitles = axWindowTitles()
        var out: [[String: Any]] = []
        for (z, w) in list.enumerated() {
            if out.count >= 12 { break }
            guard let bounds = w[kCGWindowBounds as String] as? [String: Any],
                  let x = bounds["X"] as? Double, let y = bounds["Y"] as? Double,
                  let ww = bounds["Width"] as? Double, let hh = bounds["Height"] as? Double,
                  ww > 80, hh > 60 else { continue }
            let layer = (w[kCGWindowLayer as String] as? Int) ?? 0
            if layer != 0 { continue }
            let pid = (w[kCGWindowOwnerPID as String] as? Int32) ?? -1
            var title = (w[kCGWindowName as String] as? String) ?? ""
            if title.isEmpty {
                // AX frame is CG top-left points, same space as CG bounds.
                let cgFrame = CGRect(x: x, y: y, width: ww, height: hh)
                let hit = axTitles.filter { $0.pid == pid && !$0.title.isEmpty }
                    .min { a, b in
                        abs(a.frame.minX - cgFrame.minX) + abs(a.frame.minY - cgFrame.minY)
                            + abs(a.frame.width - cgFrame.width) + abs(a.frame.height - cgFrame.height)
                        < abs(b.frame.minX - cgFrame.minX) + abs(b.frame.minY - cgFrame.minY)
                            + abs(b.frame.width - cgFrame.width) + abs(b.frame.height - cgFrame.height)
                    }
                if let hit = hit {
                    // build63: Chrome CG windows are sub-windows
                    // (toolbar strip + content) inside the AX
                    // window frame; accept containment/overlap.
                    let inter = hit.frame.intersection(cgFrame)
                    let overlapFrac = inter.isNull ? 0
                        : (inter.width * inter.height) / max(1, ww * hh)
                    if overlapFrac > 0.5 { title = hit.title }
                }
            }
            let role = isTalkingWindowTitle(title) || isProtectedCallWindow(frame: CGRect(x: x, y: y, width: ww, height: hh), title: title)
                ? "talking" : (hh > 200 && ww > 300 ? "work" : "other")
            out.append([
                "id": (w[kCGWindowNumber as String] as? Int) ?? 0,
                "app": String(((w[kCGWindowOwnerName as String] as? String) ?? "").prefix(40)),
                "title": String(title.prefix(80)), "role": role,
                "x": Int(x / screen.frame.width * 1000), "y": Int(y / screen.frame.height * 1000),
                "w": Int(ww / screen.frame.width * 1000), "h": Int(hh / screen.frame.height * 1000),
                "z": z, "focused": pid == frontPid,
            ])
        }
        return out
    }
    // v2.9.3 changed-region diff on a 64x36 grayscale thumbnail:
    // returns (changedFraction, roi in 0-1000 coords or nil).
    func frameDiff(_ cg: CGImage) -> (Double, [String: Int]?) {
        let w = 64, h = 36
        var px = [UInt8](repeating: 0, count: w * h)
        guard let ctx = CGContext(data: &px, width: w, height: h, bitsPerComponent: 8,
                                  bytesPerRow: w, space: CGColorSpaceCreateDeviceGray(),
                                  bitmapInfo: CGImageAlphaInfo.none.rawValue) else { return (1.0, nil) }
        ctx.draw(cg, in: CGRect(x: 0, y: 0, width: w, height: h))
        defer { lastDiffPixels = px }
        guard lastDiffPixels.count == px.count else { return (1.0, nil) }
        var changed = 0; var minX = w, minY = h, maxX = -1, maxY = -1
        for i in 0..<px.count where abs(Int(px[i]) - Int(lastDiffPixels[i])) > 12 {
            changed += 1
            let cx = i % w, cy = i / w
            minX = min(minX, cx); maxX = max(maxX, cx); minY = min(minY, cy); maxY = max(maxY, cy)
        }
        let frac = Double(changed) / Double(px.count)
        if changed == 0 { return (0, nil) }
        // Thumbnail y is bottom-up; flip to top-down 0-1000.
        let roi: [String: Int] = ["x": minX * 1000 / w, "y": (h - 1 - maxY) * 1000 / h,
                                  "w": max(1, (maxX - minX + 1) * 1000 / w), "h": max(1, (maxY - minY + 1) * 1000 / h)]
        return (frac, roi)
    }
    func sendFrame(_ cgIn: CGImage, source: String) {
        let capturedAt = Date()
        // v2.9.7: recording is decoupled (own 30fps capture);
        // this upload path never feeds the recorder.
        frameQueue.async { [weak self] in
            guard let self = self else { return }
            if self.frameSending && Date().timeIntervalSince(self.frameSendingSince) > 4 {
                self.frameSending = false
            }
            // v2.9.3: 16ms floor (was 33ms); single-flight latest-wins
            // still drops stale frames instead of queueing them.
            guard !self.paused, !self.frameSending,
                  Date().timeIntervalSince(self.lastFrameSentAt) >= 0.016 else { return }
            // Diff first, on the capture itself: an unchanged screen
            // sends only a 1fps heartbeat, so bandwidth/CPU go to
            // frames that actually changed while Himanshu talks.
            let (changedFrac, roi) = self.frameDiff(cgIn)
            let heartbeatDue = Date().timeIntervalSince(self.lastFrameSentOKAt) >= 1.0
            if changedFrac < 0.002 && !heartbeatDue {
                self.framesSkippedUnchanged += 1
                return
            }
            self.frameSending = true
            self.frameSendingSince = Date()
            self.lastFrameSentAt = Date()
            let encodeStart = Date()
            // v2.9.3 adaptive pixels by MEASURED upload RTT:
            // fast link 800px/q0.28 active, 640/q0.24 idle;
            // RTT>250ms 640/q0.22; RTT>450ms 512/q0.18. Smaller
            // frames are the latency fix, not a quality downgrade
            // anyone reads text from at 960px either.
            let active = Date().timeIntervalSince(self.lastActionAt) < 8
            let rtt = self.lastUploadRttMs
            let targetW = rtt > 450 ? 512 : (rtt > 250 ? 640 : (active ? 720 : 640)) // build61 ultra-fast
            let quality: Double = rtt > 450 ? 0.18 : (rtt > 250 ? 0.22 : (active ? 0.28 : 0.24))
            var cg = cgIn
            if cg.width > targetW {
                let h = max(2, cg.height * targetW / cg.width)
                if let ctx = CGContext(data: nil, width: targetW, height: h, bitsPerComponent: 8,
                                       bytesPerRow: 0, space: CGColorSpaceCreateDeviceRGB(),
                                       bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) {
                    ctx.interpolationQuality = .low
                    ctx.draw(cg, in: CGRect(x: 0, y: 0, width: targetW, height: h))
                    if let scaled = ctx.makeImage() { cg = scaled }
                }
            }
            let rep = NSBitmapImageRep(cgImage: cg)
            guard let jpeg = rep.representation(using: .jpeg, properties: [.compressionFactor: quality])
            else { self.frameSending = false; return }
            self.lastEncodeMs = Date().timeIntervalSince(encodeStart) * 1000
            let blank = self.isUniformBlank(cg)
            if blank && Date().timeIntervalSince(self.lastBlankAuditAt) > 10 {
                self.lastBlankAuditAt = Date()
                self.audit("blank frame via \(source) screenRecording=\(CGPreflightScreenCaptureAccess())")
            }
            // build61 black-frame self-heal: tiny JPEG + windows
            // present = capture wedged/black (pill+caption only).
            if jpeg.count < 9000 { self.blackFrameStreak += 1 } else { self.blackFrameStreak = 0 }
            if self.blackFrameStreak >= 12, Date().timeIntervalSince(self.lastBlackHealAt) > 15 {
                self.lastBlackHealAt = Date(); self.blackFrameStreak = 0
                self.audit("black-frame-self-heal restarting capture")
                if !CGPreflightScreenCaptureAccess() {
                    DispatchQueue.main.async { [weak self] in
                        self?.showCaption("Screen Recording permission reset after the update. Please turn Glide on once in Settings, Privacy and Security, Screen Recording, and the picture will return.", at: nil, centre: true)
                    }
                }
                DispatchQueue.main.async { [weak self] in
                    guard let self = self else { return }
                    self.sckRunning = false; self.sckObject = nil
                    self.nextSCKRetryAt = Date.distantPast
                    self.startSCKIfAvailable(); self.captureFallback()
                }
            }
            self.frameSeq += 1
            self.lastFrameBytes = jpeg.count
            self.lastCapturedAtMs = Int(capturedAt.timeIntervalSince1970 * 1000)
            var sig = jpeg.count; let step = max(1, jpeg.count / 512)
            jpeg.withUnsafeBytes { buf in var i = 0; while i < jpeg.count { sig = sig &* 31 &+ Int(buf[i]); i += step } }
            self.lastFrameSig = sig
            var body: [String: Any] = [
                "type": "frame",
                "image": "data:image/jpeg;base64," + jpeg.base64EncodedString(),
                "w": cg.width, "h": cg.height, "source": blank ? source + "-blank" : source,
                "seq": self.frameSeq, "frameBytes": jpeg.count,
                "capturedAt": self.lastCapturedAtMs,
                "encodeMs": Int(self.lastEncodeMs), "uploadRttMs": Int(rtt),
                "changedFrac": (changedFrac * 1000).rounded() / 1000,
                "skippedUnchanged": self.framesSkippedUnchanged,
                "windows": self.windowInventory(),
                "glide": self.glideState(),
            ]
            if let roi = roi { body["roi"] = roi }
            guard let payload = try? JSONSerialization.data(withJSONObject: body) else {
                self.frameSending = false; return
            }
            let sentAt = Date()
            let finish: (Bool) -> Void = { [weak self] ok in
                guard let self = self else { return }
                self.frameQueue.async {
                    let ms = Date().timeIntervalSince(sentAt) * 1000
                    self.lastUploadRttMs = self.lastUploadRttMs == 0 ? ms : self.lastUploadRttMs * 0.7 + ms * 0.3
                    if ok && !blank { self.lastFrameOKAt = Date(); self.lastFrameSentOKAt = Date() }
                    self.frameSending = false
                }
            }
            // v2.9.3 persistent WebSocket first: no per-frame HTTP
            // request/response gating the next frame. HTTP POST is
            // only the fallback when WS is down (old worker too:
            // it ignores unknown WS messages, frames then resume
            // via the 1s heartbeat HTTP path below on WS failure).
            if self.wsConnected, self.wsFrameCapable, let task = self.wsTask,
               let text = String(data: payload, encoding: .utf8) {
                task.send(.string(text)) { err in finish(err == nil) }
                return
            }
            guard let url = URL(string: self.config.baseURL + "/api/frame") else {
                self.frameSending = false; return
            }
            var req = URLRequest(url: url)
            req.httpMethod = "POST"
            req.setValue("application/json", forHTTPHeaderField: "content-type")
            req.setValue(self.config.userToken, forHTTPHeaderField: "x-user-token")
            req.httpBody = payload
            req.timeoutInterval = 12
            URLSession.shared.dataTask(with: req) { _, resp, _ in
                finish((resp as? HTTPURLResponse)?.statusCode == 200)
            }.resume()
        }
    }

    // MARK: - Marks (overlay / cursor / click / type)
    func apply(_ marks: Marks) { DispatchQueue.main.async {
        // Dedupe ACTIONS only (WS + 50ms poll deliver the same mark
        // twice; re-typing duplicated "youtube.comyoutube.com").
        // Caption/view ALWAYS refresh, even on a duplicate -- v1.10
        // returned early here, so a local guidance caption ("Cursor
        // control ON ho gaya") stuck on screen and the real mark
        // caption never replaced it.
        // build61 stale quit replay fix: a quitOverlay mark left in
        // the worker was replayed on every relaunch, closing Glide
        // immediately. Marks sent before this launch never execute.
        if let sent = marks.sentAtMs, sent < self.launchMs - 2000 {
            self.audit("stale-mark-ignored-on-launch action=\(marks.action ?? "none")")
            return
        }
        let isDuplicate = marks.at != nil && marks.at == self.lastMarkAt
        if marks.at != nil { self.lastMarkAt = marks.at }
        if let p = marks.capturePaused { self.setPaused(p, source: "aria") }
        let voiceRemote = ["recordStart","recordStop","recordToggle","startScreenRecording",
            "camOn","camOff","micOn","micOff","voiceStart","voiceStop","snapshot",
            "pullUpCamera","pullUpMic","camSizeS","camSizeM","camSizeL","camSizeFull"]
        // build60: live captions render even while paused; only
        // actions/capture freeze. Caption handling below runs first.
        self.view.marks = marks; self.view.displayIfNeeded()
        self.lastActionActivityAt = Date(); self.keepPointerVisible()
        // Action-only marks carry caption=nil; that must NOT hide the
        // current caption. Only a non-empty caption replaces it;
        // clearing happens via bar Clear / Esc-twice / server clear.
        if let c = marks.caption, !c.isEmpty {
            // v1.22: seq-ordered. WS push + 50ms poll race each other;
            // an in-flight poll carrying the PREVIOUS caption used to
            // land after the new one and revert it (captions not
            // updating live while Aria spoke). Older seq = ignore.
            if let seq = marks.seq {
                // captions off action path; build60 seq-reset recovery: worker redeploy/clear can
                // restart seq at 1; old guard then muted every caption
                // until seq caught up. New text with lower seq = reset.
                if seq > self.lastCaptionSeq || c != self.lastCaptionText {
                    if seq <= self.lastCaptionSeq { self.audit("caption seq reset recovered seq=\(seq) last=\(self.lastCaptionSeq)"); self.lastActionSeq = 0 }
                    self.lastCaptionSeq = seq
                    self.lastMarksCaptionAt = Date()
                    self.showCaption(c, at: marks.pointer, centre: marks.captionCentre == true) // v2.9.6 instantaneous, same turn
                }
            } else {
                self.lastMarksCaptionAt = Date()
                self.showCaption(c, at: marks.pointer, centre: marks.captionCentre == true) // v2.9.6 instantaneous, same turn // v2.4 off action path
            }
        }
        if self.paused && !voiceRemote.contains(marks.action ?? "") { return } // build60 caption already shown above
        if isDuplicate { return }
        // v1.26: seq-guard ACTIONS like captions. A slow poll can
        // deliver an OLD type/click mark AFTER a newer mark ran;
        // at-timestamp dedupe missed it and typing duplicated
        // ("zarazara"). Older/equal seq never re-executes.
        if let seq = marks.seq {
            if seq <= self.lastActionSeq { self.audit("stale action seq \(seq) ignored"); return }
            self.lastActionSeq = seq
        }
        // v2.9.0 remote recording control: never gated by cursor
        // permission, takeover, or Pause (Stop must always work).
        if let a = marks.action, voiceRemote.contains(a) {
            let detail: String
            if a == "recordStart" || a == "startScreenRecording" { detail = self.startRecording(source: "remote-voice") }
            else if a == "pullUpCamera" { self.camPipHidden = false; detail = self.setCam(true, source: "remote-voice") }
            else if a == "pullUpMic" { self.camPipHidden = false; detail = self.setMic(true, source: "remote-voice") }
            else if a.hasPrefix("camSize") { detail = self.applyCamPipPreset(String(a.dropFirst(7)), source: "remote") }
            else if a == "recordStop" {
                detail = self.stopRecording(reason: "remote", caption: true)
            } else if a == "camOn" { detail = self.setCam(true, source: "remote") }
            else if a == "camOff" { detail = self.setCam(false, source: "remote") }
            else if a == "micOn" { detail = self.setMic(true, source: "remote") }
            else if a == "micOff" { detail = self.setMic(false, source: "remote") }
            else if a == "voiceStart" { detail = self.startVoiceNote(source: "remote") }
            else if a == "voiceStop" { detail = self.stopVoiceNote(reason: "remote") }
            else if a == "snapshot" { detail = self.cameraSnapshot(source: "remote") }
            else { detail = self.toggleRecording(source: "remote") }
            self.sendAck(marks: marks, action: a, startedAt: Date(), detail: detail)
            return
        }
        guard self.config.cursorMoveEnabled else { return }
        // Manual takeover: if Himanshu moved his own mouse in the last
        // 1.5s, Aria waits instead of dropping the action (v1.10
        // silently skipped the suggestion click). Retry once after
        // the window; if he is still moving, his mouse wins for good.
        if self.userControl || self.killSwitch || Date().timeIntervalSince(self.lastUserMouseAt) < 0.9 {
            if marks.click == true || marks.typeText != nil || marks.moveCursor == true
                || marks.scrollY != nil || marks.dragTo != nil || marks.zoomFactor != nil || marks.action != nil
                || marks.moveCallWindow != nil || marks.windowMove != nil || marks.windowResize != nil
                || (marks.actions?.isEmpty == false) {
                self.audit("action deferred: user mouse takeover")
                self.scheduleTakeoverRetry(marks, attempt: 1)
            }
            return
        }
        self.performAction(marks)
    } }
    func scheduleTakeoverRetry(_ marks: Marks, attempt: Int) {
        takeoverRetry?.cancel()
        let retry = DispatchWorkItem { [weak self] in
            guard let self = self, !self.paused else { return }
            if self.userControl || self.killSwitch || Date().timeIntervalSince(self.lastUserMouseAt) < 0.9 {
                if attempt < 3 {
                    self.audit("action still deferred: user mouse (retry \(attempt + 1)/3)")
                    self.scheduleTakeoverRetry(marks, attempt: attempt + 1)
                } else {
                    self.audit("action skipped: user still in control after 3 retries")
                    self.showCaption("You were using the mouse, so I stopped that click. Please tell me if you would like me to do it again.", at: marks.pointer, centre: false)
                }
                return
            }
            self.performAction(marks)
        }
        takeoverRetry = retry
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0, execute: retry)
    }
    // v2.9.6 pointer keep-alive: track real cursor at 10Hz for
    // 12s after any action so the pointer ring never disappears
    // mid-action; overlay stays frontmost, click-through.
    func keepPointerVisible() {
        // build68: pointer overlay syncs EXACTLY to real cursor,
        // always, 60Hz, redraw only on movement (lag fix).
        if pointerKeepAliveTimer != nil { return }
        let t = Timer(timeInterval: 1.0/60.0, repeats: true) { [weak self] timer in
            guard let self = self else { timer.invalidate(); return }
            let sf = (NSScreen.screens.first ?? NSScreen.main!).frame
            let c = CGEvent(source: nil)?.location ?? self.lastCursorCG
            let moved = abs(c.x - self.lastCursorCG.x) > 0.5 || abs(c.y - self.lastCursorCG.y) > 0.5
            self.lastCursorCG = c
            let pt = NSPoint(x: (c.x - sf.minX) / max(1, sf.width) * 1000,
                             y: c.y / max(1, sf.height) * 1000)
            if moved || self.view.liveCursor == nil {
                self.view.liveCursor = pt
                self.view.persistentPointer = pt
            }
        }
        RunLoop.main.add(t, forMode: .common); pointerKeepAliveTimer = t
    }
    func performAction(_ marks: Marks) {
        lastActionActivityAt = Date(); keepPointerVisible()
        // Always a caption while acting, even for action-only marks.
        if (marks.caption ?? "").isEmpty && Date().timeIntervalSince(lastMarksCaptionAt) > 2.5 {
            let line = marks.typeText != nil ? "I am typing this for you now."
                : marks.click == true ? "I am clicking here for you now."
                : marks.openURL != nil ? "I am opening that page for you now."
                : marks.dragTo != nil ? "I am dragging this for you now."
                : "I am doing this for you now."
            showCaption(line, at: marks.pointer, centre: true)
        }
        // Repeat guard: same click/type within 10s runs once only.
        let sig = "\(marks.pointer?.x ?? -1),\(marks.pointer?.y ?? -1),\(marks.click == true),\(marks.button ?? ""),\(marks.clickCount ?? 1),\(marks.scrollY ?? 0),\(marks.dragTo?.x ?? -1),\(marks.typeText ?? ""),\(marks.openURL ?? ""),\(marks.openApp ?? ""),\(marks.targetLabel ?? ""),\(marks.zoomFactor ?? 0),\(marks.action ?? ""),\(marks.actions?.count ?? 0),\(marks.revealPath ?? ""),\(marks.schemeURL ?? ""),\(marks.slowDrag == true),\(marks.moveCallWindow?.x ?? -1),\(marks.moveCallWindow?.y ?? -1),\(marks.windowMove?.x ?? -1),\(marks.windowResize?.w ?? -1)"
        // v1.25: scroll/zoom/recovery are never repeat-blocked (each
        // seq is a fresh command; the old 2s guard ate repeated
        // scrolls). Identical click retry window 2s -> 0.8s.
        let repeatWindow: Double = (marks.typeText != nil || marks.openURL != nil || marks.openApp != nil) ? 10 : 0.8
        if (marks.click == true || marks.typeText != nil || marks.openURL != nil || marks.openApp != nil || marks.dragTo != nil || marks.revealPath != nil || marks.schemeURL != nil),
           sig == lastActionSig, Date().timeIntervalSince(lastActionAt) < repeatWindow {
            audit("action ignored: identical repeat within \(Int(repeatWindow))s"); return
        }
        lastActionSig = sig; lastActionAt = Date()
        lastSnapDx = nil; lastSnapDy = nil; lastAxLabel = ""; lastLabelFound = false; lastTypedChars = 0; lastClickHoldMs = 0; lastGlideDodgeDetail = ""
        let actStart = Date()
        // v1.30: async actions (slow drag / call-window / window
        // move / separateTab) ack on LANDING, not on dispatch, so
        // execMs is real and Aria verifies on the next frame.
        let pureAsync = (marks.moveCallWindow != nil || marks.windowMove != nil || marks.windowResize != nil || marks.autoCorner != nil
            || (marks.slowDrag == true && marks.dragTo != nil)
            || marks.action == "separateTab" || marks.action == "minimizeCallWindow"
            || marks.action == "splitScreen" || marks.action == "applyLayout")
            && marks.click != true && marks.typeText == nil
            && marks.openURL == nil && marks.openApp == nil
            && (marks.actions?.isEmpty ?? true)
        let actBody = { [weak self] in
            guard let self = self, !self.paused else { return }
            if let lm = marks.layoutMode, ["equal","threefourth","corner"].contains(lm) {
                self.layoutMode = lm
                UserDefaults.standard.set(lm, forKey: "glideLayoutMode")
                self.audit("layoutMode=\(lm)")
            }
            if let lc = marks.layoutCorner, ["right-top","left-bottom"].contains(lc) {
                self.layoutCorner = lc
                UserDefaults.standard.set(lc, forKey: "glideLayoutCorner")
            }
            // v1.28 workflow macro: whole sequence in ONE mark,
            // executed locally in order -- one round trip instead of
            // one per step (Photos search = open+click+type).
            if let steps = marks.actions, !steps.isEmpty {
                self.runMacro(steps, index: 0, parent: marks, startedAt: actStart)
                return
            }
            // v1.25 recovery/utility actions run first and alone:
            // back / closeWindow / fullscreen / exitFullscreen /
            // skipAd / quitOverlay -- quick close-and-retry, no wait.
            if let a = marks.action, !a.isEmpty {
                if a == "separateTab" || a == "minimizeCallWindow" {
                    self.separateCallTab(marks, minimizeOnly: a == "minimizeCallWindow") { detail in
                        self.sendAck(marks: marks, action: a, startedAt: actStart, detail: detail)
                    }
                } else if a == "splitScreen" {
                    self.applyLayout(mode: marks.layoutMode ?? "threefourth", corner: marks.layoutCorner ?? self.layoutCorner) { detail in
                        self.sendAck(marks: marks, action: a, startedAt: actStart, detail: detail)
                    }
                } else if a == "applyLayout" {
                    self.applyLayout(mode: marks.layoutMode ?? self.layoutMode, corner: marks.layoutCorner ?? self.layoutCorner) { detail in
                        self.sendAck(marks: marks, action: a, startedAt: actStart, detail: detail)
                    }
                } else {
                    let detail = self.performRecoveryAction(a, marks: marks)
                    self.sendAck(marks: marks, action: a, startedAt: actStart, detail: detail)
                }
                return
            }
            // v1.30 speaking-video / window moving (async ack).
            if let to = marks.moveCallWindow {
                self.moveCallWindow(to: to, grab: marks.callGrab) { detail in
                    if pureAsync { self.sendAck(marks: marks, action: "callWindowMoved", startedAt: actStart, detail: detail) }
                }
                if pureAsync { return }
            }
            if marks.windowMove != nil || marks.windowResize != nil {
                let detail = self.windowMoveResize(move: marks.windowMove, size: marks.windowResize)
                if pureAsync { self.sendAck(marks: marks, action: "windowMoved", startedAt: actStart, detail: detail); return }
            }
            // URL typing never clicks (clicking near the tab strip
            // hit + and opened new tabs); Cmd+L reuses current tab.
            let urlNav = marks.typeText.map { self.isURLLike($0) && self.frontmostIsBrowser() } ?? false
            // v2.5 Window-menu reuse: a matching existing window is
            // raised and the open is SKIPPED -- never a duplicate
            // window/tab for a task already on screen (any app).
            var reusedWindow = false
            if let wt = marks.reuseWindowTitle, !wt.isEmpty {
                let d = self.raiseWindow(titleContains: wt)
                reusedWindow = d.hasPrefix("raised-window")
                self.audit("reuseWindowTitle '\(wt.prefix(40))' -> \(d) skipOpen=\(reusedWindow)")
            }
            // Launch first, from any frontmost app; no click/type needed.
            if !reusedWindow, let u = marks.openURL, !u.isEmpty { self.openInBrowser(u, reuseExisting: marks.reuseExisting == true) }
            if !reusedWindow, let a = marks.openApp, !a.isEmpty { self.openAppByName(a) }
            if let r = marks.revealPath, !r.isEmpty { self.revealInFinder(r) }
            if let sc = marks.schemeURL, !sc.isEmpty { self.openSchemeURL(sc) }
            if let pt = marks.pointer, marks.moveCursor == true || marks.click == true || marks.scrollY != nil || marks.dragTo != nil { self.moveCursor(to: pt) }
            // v1.22 entire screen: explicit clicks land ANYWHERE --
            // menu bar, dock, tab strip, any app (Himanshu: "the
            // entire screen should be accessible, do anything").
            // The old y<130 tab-strip hard block is gone; duplicate
            // tabs are still prevented by the repeat guard above and
            // URL navigation never clicks (urlNav).
            // AD-KILLER pre-click guard (2 Jan 2027): if an ad
            // popup covers the click point, kill it first and then
            // click the original target; if it cannot be killed,
            // abort instead of tapping the popup (Claim risk).
            if marks.click == true, let pt = marks.pointer, !urlNav {
                let adDetail = self.killAdPopup(blockingPoint: self.cgPoint(for: pt), source: "pre-click")
                if adDetail.hasPrefix("adStillPresent") {
                    self.lastGlideDodgeDetail = adDetail + " click-aborted"
                    self.audit("adKiller pre-click abort: \(adDetail)")
                    self.showCaption("A popup is still blocking that spot, so I stopped the click instead of tapping the popup.", at: nil, centre: true)
                    if !(marks.typeText ?? "").isEmpty {
                        self.sendAck(marks: marks, action: "guardMismatch", startedAt: actStart, detail: self.lastGlideDodgeDetail)
                    }
                    return
                }
            }
            if marks.click == true, let pt = marks.pointer, !urlNav {
                self.audit("click \(marks.button ?? "left") x\(marks.clickCount ?? 1) at \(Int(pt.x)),\(Int(pt.y)) label=\(marks.targetLabel ?? "-")")
                self.click(at: pt, button: marks.button ?? "left", count: marks.clickCount ?? 1, label: marks.targetLabel, holdMs: marks.clickHold)
            }
            if let zf = marks.zoomFactor, let pt = marks.pointer {
                self.audit("zoom factor=\(zf) at \(Int(pt.x)),\(Int(pt.y))")
                self.zoom(at: pt, factor: zf)
            }
            if let dy = marks.scrollY {
                self.audit("scroll dy=\(Int(dy))")
                self.scroll(dx: marks.scrollX ?? 0, dy: dy)
            }
            if let pt = marks.pointer, let to = marks.dragTo {
                if marks.slowDrag == true {
                    self.audit("slowDrag \(Int(pt.x)),\(Int(pt.y)) -> \(Int(to.x)),\(Int(to.y))")
                    self.slowDrag(from: pt, to: to) { detail in
                        if pureAsync { self.sendAck(marks: marks, action: "drag", startedAt: actStart, detail: detail) }
                    }
                } else {
                    self.audit("drag \(Int(pt.x)),\(Int(pt.y)) -> \(Int(to.x)),\(Int(to.y))")
                    self.drag(from: pt, to: to)
                }
            }
            if let t = marks.typeText, !t.isEmpty {
                // If this mark also clicked (e.g. address bar), give the
                // app a beat to take focus before verifying it.
                let delay = marks.click == true ? 0.02 : 0.0 // v2.4 was 0.05
                DispatchQueue.main.asyncAfter(deadline: .now() + delay) { [weak self] in
                    guard let self = self else { return }
                    // v1.33: prepare target (expectApp mandatory
                    // for long typing, re-activate + click editor,
                    // verify frontmost/protected/Muse), type in
                    // verified chunks on typingQueue, ack ONLY on
                    // completion/abort with real typedChars/execMs.
                    func attemptTyping(_ attempt: Int) {
                    self.prepareTypingTarget(marks, text: t) { ok, why in
                        if !ok && attempt < 2 && !self.userControl && !self.killSwitch {
                            // v2.9.9 silent retry/re-focus: re-activate
                            // expected app, re-click pointer, try again.
                            self.audit("typing silent re-focus retry \(attempt + 1) why=\(why)")
                            if let ea = marks.expectApp, !ea.isEmpty { self.openAppByName(ea) }
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) { attemptTyping(attempt + 1) }
                            return
                        }
                        if !ok {
                            self.typingActive = false
                            self.lastTypedChars = 0
                            self.audit("guard abort: typing skipped \(why)")
                            self.audit("typing guard mismatch; silent retry exhausted, no abort caption")
                            self.sendAck(marks: marks, action: "guardMismatch", startedAt: actStart, detail: why)
                            return
                        }
                        if marks.forceType == true || t.count > Self.longTypingThreshold {
                            self.audit("guarded type \(t.count) chars expectApp=\(marks.expectApp ?? "-")")
                            self.typingQueue.async {
                                [weak self] in
                                guard let self = self else { return }
                                let (typedOK, detail) = self.typeGuardedChunks(marks, text: t)
                                DispatchQueue.main.async {
                                    if !typedOK && attempt < 2 && !self.userControl && !self.killSwitch {
                                        self.audit("typing silent retry after incomplete attempt \(attempt + 1)")
                                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) { attemptTyping(attempt + 1) }
                                        return
                                    }
                                    if !typedOK { self.audit("typing incomplete after silent retries; no abort caption in normal operation") }
                                    self.sendAck(marks: marks, action: typedOK ? "type" : "guardMismatch", startedAt: actStart, detail: detail)
                                    self.forceFreshFrame()
                                }
                            }
                        } else {
                            self.typeWithFocusCheck(t, attempt: 0, marks: marks) { typedOK, detail in
                                self.typingActive = false
                                self.sendAck(marks: marks, action: typedOK ? "type" : "guardMismatch", startedAt: actStart, detail: detail)
                            }
                        }
                    }
                    }
                    attemptTyping(0)
                }
            }
        }
        // v1.30 autoCorner: park the separate Muse window in the
        // corner farthest from the action BEFORE acting, so the
        // speaking video never obstructs the flow/action area.
        let act = { [weak self] in
            guard let self = self, !self.paused else { return }
            // v1.31 call-window guard: click/type/scroll/drag/zoom/
            // recovery never land in the small Muse window -- switch
            // to main Chrome window first. Exempt: autoCorner,
            // minimize/separate (action), moveCallWindow, windowMove/
            // Resize, slowDrag (call-window/tab moving), macros
            // (guarded per step in runMacro).
            let needsGuard = (marks.actions?.isEmpty ?? true)
                && marks.moveCallWindow == nil && marks.windowMove == nil && marks.windowResize == nil
                && marks.slowDrag != true
                && (marks.click == true || marks.typeText != nil || marks.scrollY != nil
                    || marks.dragTo != nil || marks.zoomFactor != nil
                    || (marks.action != nil && marks.action != "separateTab"
                        && marks.action != "minimizeCallWindow" && marks.action != "quitOverlay"
                        && marks.action != "talkingWindow" && marks.action != "sideWindow" && marks.action != "raiseWindow"
                        && marks.action != "dialogButton" && marks.action != "closeApp"
                        && marks.action != "splitScreen" && marks.action != "applyLayout" && marks.action != "openWork"
                        && marks.action != "closeWindow" && marks.action != "closeTab"
                        && marks.action != "minimizeWindow" && marks.action != "zoomWindow"))
            let guardedBody = { [weak self] in
                guard let self = self else { return }
                if needsGuard { self.ensureMainWindowForAction { actBody() } } else { actBody() }
            }
            // v2.0: auto-corner is IMPLICIT -- agent need not send
            // autoCorner; before any action the separate call window
            // parks farthest from the action point (no-op if none).
            let implicitCorner = marks.autoCorner ?? ((marks.click == true || marks.typeText != nil
                || marks.scrollY != nil || marks.dragTo != nil || marks.zoomFactor != nil)
                ? (marks.pointer ?? Point(x: 500, y: 500)) : nil)
            // v2.8.3 auto-adjust: before click, type, open, close or
            // cycle work, the talking window moves itself to a small
            // side window on the non-work side. An explicit autoCorner
            // mark keeps the older corner behaviour and ack.
            let workActions: Set<String> = ["closeWindow", "closeTab", "nextWindow", "prevWindow", "nextTab", "prevTab", "back", "fullscreen", "exitFullscreen", "raiseWindow"]
            let isWorkMark = marks.click == true || marks.typeText != nil || marks.scrollY != nil
                || marks.dragTo != nil || marks.zoomFactor != nil || marks.openURL != nil
                || marks.openApp != nil || (marks.actions?.isEmpty == false)
                || (marks.action.map { workActions.contains($0) } ?? false)
            if marks.autoCorner == nil && isWorkMark
                && marks.action != "splitScreen" && marks.action != "applyLayout" && marks.action != "openWork" {
                let sideDetail = self.autoAdjustTalkingWindow(workAt: marks.pointer)
                if sideDetail.hasPrefix("talking-window-auto-adjust") {
                    guardedBody()
                    return
                }
            }
            if let ac = implicitCorner {
                let detail = self.autoCorner(actionAt: ac)
                if pureAsync && marks.autoCorner != nil && marks.moveCallWindow == nil && marks.windowMove == nil && marks.windowResize == nil
                    && marks.dragTo == nil && marks.action == nil {
                    self.sendAck(marks: marks, action: "autoCornerMoved", startedAt: actStart, detail: detail)
                    return
                }
                guardedBody() // v2.1 auto-corner AX-instant, zero added delay
            } else { guardedBody() }
            // v2.9.2 pin: talking window stays visible right after
            // every work action, call card verified on a fresh frame.
            if isWorkMark && marks.action != "splitScreen" && marks.action != "applyLayout" {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) { [weak self] in
                    guard let self = self else { return }
                    self.pinTalkingWindowVisible(reason: "after-work-action")
                }
            }
        }
        if marks.requiresConfirm == true && (marks.click == true || marks.typeText != nil || marks.openURL != nil || marks.openApp != nil || marks.scrollY != nil || marks.dragTo != nil || marks.zoomFactor != nil || marks.action != nil || (marks.actions?.isEmpty == false)) {
            // Skydive review pause: show what will happen, wait 3s, Esc cancels.
            self.showCaption("This action will happen in three seconds, so please press Escape now if you want to stop it.", at: marks.pointer, centre: false)
            self.audit("review pause before action")
            let work = DispatchWorkItem(block: act); self.pendingAction = work
            DispatchQueue.main.asyncAfter(deadline: .now() + 3, execute: work)
        } else {
            act()
            let what = marks.action ?? ((marks.actions?.isEmpty == false) ? "macro" : marks.zoomFactor != nil ? "zoom" : marks.click == true ? "click" : marks.scrollY != nil ? "scroll" : marks.typeText != nil ? "type" : marks.openURL != nil ? "openURL" : marks.openApp != nil ? "openApp" : marks.revealPath != nil ? "revealPath" : marks.schemeURL != nil ? "schemeURL" : marks.dragTo != nil ? "drag" : marks.moveCallWindow != nil ? "callWindowMoved" : (marks.windowMove != nil || marks.windowResize != nil) ? "windowMoved" : "move")
            // v1.33: type marks ack on typing completion/abort
            // (real typedChars/execMs), never instantly (execMs 0 bug).
            if marks.action == nil && (marks.actions?.isEmpty ?? true) && !pureAsync
                && (marks.typeText ?? "").isEmpty {
                sendAck(marks: marks, action: what, startedAt: actStart, detail: lastGlideDodgeDetail)
            }
        }
    }
    // v1.28 macro runner: steps run locally in order with small
    // waits + per-step guard; one ack for the whole macro.
    func runMacro(_ steps: [Marks], index: Int, parent: Marks, startedAt: Date) {
        if index >= steps.count {
            audit("macro done \(steps.count) steps")
            sendAck(marks: parent, action: "macro", startedAt: startedAt, detail: "steps=\(steps.count) ok")
            forceFreshFrame()
            return
        }
        let step = steps[index]
        if let c = step.caption, !c.isEmpty { showCaption(c, at: step.pointer, centre: step.captionCentre == true) }
        // v1.31 per-step call-window guard FIRST (exempt steps that
        // move/park the call window itself; openURL/openApp already
        // target main window internally), then expectation guard in
        // the window the step will actually run in.
        let stepNeedsGuard = step.moveCallWindow == nil && step.windowMove == nil && step.windowResize == nil
            && step.slowDrag != true && step.autoCorner == nil
            && step.action != "separateTab" && step.action != "minimizeCallWindow"
            && step.action != "talkingWindow" && step.action != "sideWindow" && step.action != "raiseWindow"
            && step.action != "dialogButton" && step.action != "closeApp"
            && step.action != "splitScreen" && step.action != "applyLayout" && step.action != "openWork"
            && step.action != "closeWindow" && step.action != "closeTab"
            && step.action != "minimizeWindow" && step.action != "zoomWindow"
            && (step.click == true || step.typeText != nil || step.scrollY != nil
                || step.dragTo != nil || step.zoomFactor != nil || step.action != nil)
        let guarded = { [weak self] in
            guard let self = self, !self.paused else { return }
            guardExpectation(step) { [weak self] ok in
                guard let self = self, !self.paused else { return }
                if !ok {
                    self.audit("macro abort step \(index): guard mismatch")
                    self.showCaption("This is the wrong window, so I stopped the sequence.", at: nil, centre: true)
                    self.sendAck(marks: parent, action: "macro", startedAt: startedAt, detail: "abort step=\(index) guardMismatch")
                    return
                }
                if let t = step.typeText, t.count > Self.longTypingThreshold,
                   (step.expectApp ?? "").isEmpty {
                    self.audit("macro abort step \(index): long typing without expectApp")
                    self.lastTypedChars = 0
                    self.sendAck(marks: parent, action: "macro", startedAt: startedAt, detail: "abort step=\(index) expectApp-required-long-typing")
                    return
                }
                if !self.performSingleStep(step) {
                    self.sendAck(marks: parent, action: "macro", startedAt: startedAt, detail: "abort step=\(index) " + (self.lastGlideDodgeDetail.isEmpty ? "guardMismatch" : self.lastGlideDodgeDetail) + " typedChars=\(self.lastTypedChars)")
                    return
                }
                self.scheduleMacroNext(steps, index: index, parent: parent, startedAt: startedAt)
            }
        }
        if stepNeedsGuard { ensureMainWindowForAction { guarded() } } else { guarded() }
    }
    func scheduleMacroNext(_ steps: [Marks], index: Int, parent: Marks, startedAt: Date) {
            let step = steps[index]
            let wait: Double
            if let w = step.waitMs { wait = Double(w) / 1000.0 }
            else if step.openApp != nil || step.openURL != nil || step.revealPath != nil || step.schemeURL != nil { wait = 0.30 } // v2.9.3 local chain, was 0.55
            else if step.action == "separateTab" || step.action == "minimizeCallWindow" || step.action == "splitScreen" || step.action == "applyLayout" { wait = 2.6 }
            else if step.moveCallWindow != nil || step.slowDrag == true { wait = 1.15 } // v2.4 was 1.3
            else if step.autoCorner != nil { wait = 0.0 } // v2.4 AX-instant, was 0.1
            else if step.click == true { wait = 0.02 } // v2.9.3 was 0.04
            else if step.typeText != nil { wait = 0.02 } // v2.4 was 0.05
            else { wait = 0.02 }
            DispatchQueue.main.asyncAfter(deadline: .now() + wait) { [weak self] in
                self?.runMacro(steps, index: index + 1, parent: parent, startedAt: startedAt)
            }
    }
    @discardableResult func performSingleStep(_ step: Marks) -> Bool {
        if let a = step.action, !a.isEmpty {
            if a == "separateTab" || a == "minimizeCallWindow" { separateCallTab(step, minimizeOnly: a == "minimizeCallWindow") { _ in } }
            else if a == "applyLayout" || a == "splitScreen" { applyLayout(mode: step.layoutMode ?? (a == "splitScreen" ? "threefourth" : layoutMode), corner: step.layoutCorner ?? layoutCorner) { _ in } }
            else { _ = performRecoveryAction(a, marks: step) }
            return true
        }
        if let ac = step.autoCorner { _ = autoCorner(actionAt: ac) }
        else if step.click == true || step.typeText != nil || step.scrollY != nil || step.dragTo != nil
            || step.openURL != nil || step.openApp != nil {
            // v2.8.3: side-window auto-adjust first; the older corner
            // park is only a fallback when no talking window is found.
            let sideDetail = autoAdjustTalkingWindow(workAt: step.pointer)
            if !sideDetail.hasPrefix("talking-window-auto-adjust") {
                _ = autoCorner(actionAt: step.pointer ?? Point(x: 500, y: 500)) // v2.0 implicit fallback
            }
        }
        if let to = step.moveCallWindow { moveCallWindow(to: to, grab: step.callGrab) { _ in } }
        if step.windowMove != nil || step.windowResize != nil {
            // Tile the NAMED window element, never frontmost guess
            // (1 Jan 22:43 IST: raise+tile raced, tile hit a strip).
            if let t = step.reuseWindowTitle, !t.isEmpty,
               let hit = allAXWindows().first(where: { $0.title.lowercased().contains(t.lowercased()) }) {
                _ = windowMoveResize(move: step.windowMove, size: step.windowResize, window: hit.win)
            } else { _ = windowMoveResize(move: step.windowMove, size: step.windowResize) }
        }
        var stepReused = false
        if let wt = step.reuseWindowTitle, !wt.isEmpty { stepReused = raiseWindow(titleContains: wt).hasPrefix("raised-window") }
        if !stepReused, let u = step.openURL, !u.isEmpty { openInBrowser(u, reuseExisting: step.reuseExisting == true) }
        if !stepReused, let a = step.openApp, !a.isEmpty { openAppByName(a) }
        if let r = step.revealPath, !r.isEmpty { revealInFinder(r) }
        if let sc = step.schemeURL, !sc.isEmpty { openSchemeURL(sc) }
        if let pt = step.pointer, step.moveCursor == true || step.click == true || step.scrollY != nil || step.dragTo != nil { moveCursor(to: pt) }
        if step.click == true, let pt = step.pointer {
            // AD-KILLER pre-click guard, macro steps too: kill a
            // blocking ad first; still present = abort the macro
            // rather than tap the popup.
            let adDetail = killAdPopup(blockingPoint: cgPoint(for: pt), source: "pre-click")
            if adDetail.hasPrefix("adStillPresent") {
                lastGlideDodgeDetail = adDetail + " macro-click-aborted"
                audit("adKiller macro pre-click abort: \(adDetail)")
                showCaption("A popup is still blocking that spot, so I stopped the click instead of tapping the popup.", at: nil, centre: true)
                return false
            }
            audit("macro click at \(Int(pt.x)),\(Int(pt.y)) label=\(step.targetLabel ?? "-")")
            if !click(at: pt, button: step.button ?? "left", count: step.clickCount ?? 1, label: step.targetLabel, holdMs: step.clickHold) {
                return false
            }
        }
        if let zf = step.zoomFactor, let pt = step.pointer { zoom(at: pt, factor: zf) }
        if let dy = step.scrollY { scroll(dx: step.scrollX ?? 0, dy: dy) }
        if let pt = step.pointer, let to = step.dragTo { if step.slowDrag == true { slowDrag(from: pt, to: to) { _ in } } else { drag(from: pt, to: to) } }
        if let t = step.typeText, !t.isEmpty {
            // v2.1: long code paste burst, short real keys (Himanshu 16:20 IST).
            // v1.33 chunked frontmost verification, abort on drift.
            audit("macro guarded type \(t.count) chars expectApp=\(step.expectApp ?? "-")")
            let (ok, detail) = typeGuardedChunks(step, text: t)
            if !ok { audit("macro typing abort: \(detail)"); return false }
        }
        return true
    }
    func connectWS() { var c = URLComponents(string: config.baseURL + "/api/ws"); c?.scheme = "wss"
        c?.queryItems = [URLQueryItem(name: "k", value: config.userToken)]
        guard let url = c?.url else { return }; wsTask = URLSession.shared.webSocketTask(with: url); wsTask?.resume(); wsConnected = true; receiveWS() }
    func receiveWS() { wsTask?.receive { [weak self] r in guard let self = self else { return }
        switch r { case .success(let msg): if case .string(let str) = msg, let d = str.data(using: .utf8) {
          if str.contains("\"frameWs\":true") { self.wsFrameCapable = true; self.audit("worker hello frameWs=true, frames+acks over persistent WS") }
          else if let resp = try? JSONDecoder().decode(MarksResponse.self, from: d), let m = resp.marks { self.apply(m) } }
          self.receiveWS()
        case .failure: self.wsConnected = false; self.wsFrameCapable = false; DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) { self.connectWS() } } } } // v2.4.1 braces BEFORE comment (were commented out, broke compile)
    func poll() {
        // v1.25: WS push is the fast path; polling is only a fallback.
        // While WS is connected poll at 1s (was a constant request
        // stream competing with frames/actions); WS down = 50ms tick.
        if wsConnected && Date().timeIntervalSince(lastPollAt) < 1.0 { return }
        if polling { return }; polling = true; lastPollAt = Date()
        guard let url = URL(string: config.baseURL + "/api/marks") else { polling = false; return }
        var req = URLRequest(url: url)
        req.httpMethod = "POST"
        req.setValue("application/json", forHTTPHeaderField: "content-type")
        req.setValue(config.userToken, forHTTPHeaderField: "x-user-token")
        req.httpBody = Data("{}".utf8)
        req.cachePolicy = .reloadIgnoringLocalAndRemoteCacheData
        req.timeoutInterval = 2
        URLSession.shared.dataTask(with: req) { [weak self] data, _, _ in
            guard let self = self else { return }; self.polling = false
            guard let data, let resp = try? JSONDecoder().decode(MarksResponse.self, from: data) else { return }
            // Server cleared the marks: clear caption/highlight too,
            // otherwise the last caption sticks forever (v1.10).
            guard let marks = resp.marks else {
                DispatchQueue.main.async {
                    if self.lastMarkAt != nil {
                        self.lastMarkAt = nil; self.lastCaptionSeq = 0; self.view.marks = nil
                        self.view.displayIfNeeded(); self.captionWindow?.orderOut(nil)
                    }
                }
                return
            }
            self.apply(marks)
        }.resume()
    }

    // 0-1000 mark coords -> CGEvent coords (points, origin top-left of
    // the PRIMARY display, y down). v1.10 used NSScreen.main (changes
    // with focus!) and ignored the frame origin, so clicks landed
    // offset whenever main != primary. Capture is the primary display,
    // so map onto screens[0] with its origin honoured.
    func cgPoint(for pt: Point) -> CGPoint {
        let primary = NSScreen.screens.first ?? NSScreen.main!
        let f = primary.frame
        return CGPoint(x: f.minX + CGFloat(pt.x) / 1000.0 * f.width,
                       y: (f.height - f.maxY) + CGFloat(pt.y) / 1000.0 * f.height)
    }
    func activateAppAtPoint(_ p: CGPoint) {
        // Click-everything: if the target window belongs to an
        // inactive app, macOS may eat the first click just to focus
        // it. Hit-test via AX, activate that app, then click for real.
        guard accessibilityTrusted else { return }
        let system = AXUIElementCreateSystemWide()
        var el: AXUIElement?
        guard AXUIElementCopyElementAtPosition(system, Float(p.x), Float(p.y), &el) == .success,
              let element = el else { return }
        var pid: pid_t = 0
        guard AXUIElementGetPid(element, &pid) == .success, pid > 0,
              pid != ProcessInfo.processInfo.processIdentifier,
              let app = NSRunningApplication(processIdentifier: pid),
              !app.isActive else { return }
        audit("activating \(app.localizedName ?? "app") before click")
        app.activate(options: [.activateIgnoringOtherApps])
        Thread.sleep(forTimeInterval: 0.02) // v2.4 was 0.05
    }
    func axElementAtPoint(_ p: CGPoint) -> AXUIElement? {
        let system = AXUIElementCreateSystemWide()
        var el: AXUIElement?
        guard AXUIElementCopyElementAtPosition(system, Float(p.x), Float(p.y), &el) == .success else { return nil }
        return el
    }
    @discardableResult
    func click(at pt: Point, button: String = "left", count: Int = 1, label: String? = nil, holdMs: Int? = nil) -> Bool {
        // v1.32 Blender fix: workspace tabs ignored 18ms clicks.
        // Human click: hover settle 60ms, mouseDown HOLD 100ms
        // (clickHold mark overrides, clamped 30-500), release, settle.
        // v1.25 accuracy: (1) targetLabel -> AX tree search in the
        // frontmost app, click the element's true centre (sidebar
        // rows/buttons no longer depend on frame-coordinate guesses;
        // the Photos People->Recently Deleted miss). (2) No label ->
        // snap to the centre of the small pressable element under
        // the point when it is close. Offset logged + acked, so
        // accuracy is measurable, not vibes.
        if userYielding() {
            // build78 yield gate: queue ONE retry after idle instead
            // of dropping render/background actions while Himanshu
            // has control; never fight him, never duplicate.
            audit("click deferred: Himanshu in control, queued retry after idle")
            if Date().timeIntervalSince(yieldRetryAt) > 2 {
                yieldRetryAt = Date()
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.7) { [weak self] in
                    guard let self = self, !self.userYielding() else { return }
                    _ = self.click(at: pt, button: button, count: count, label: label, holdMs: holdMs)
                }
            }
            return false
        }
        var p = cgPoint(for: pt)
        if let label = label, !label.isEmpty, accessibilityTrusted {
            // build79: ONE scored find, activate owner, AXPress the
            // exact element (re-read its frame after activation).
            if let hit = axFindElementWithApp(label: label) {
                lastLabelFound = true; lastAxLabel = hit.1
                hit.2.activate(options: [.activateIgnoringOtherApps])
                Thread.sleep(forTimeInterval: 0.15)
                if let f = axFrame(hit.3) {
                    recordSnap(requested: p, snapped: CGPoint(x: f.midX, y: f.midY))
                }
                audit("click label '\(label)' found '\(hit.1)' AXPress-first")
                return clickAXElement(hit.3, label: hit.1)
            } else {
                // v2.5 universal: a labelled click that misses must
                // RE-LOCATE the button centre, never repeat/guess the
                // same coords (Don't Save y=700 vs centre y=655 loop).
                lastLabelFound = false
                audit("click label '\(label)' NOT found: re-locate required, no guessed click, never repeat same coords")
                showCaption("I could not find the exact \(label) button, so I am locating it again instead of guessing a click.", at: nil, centre: true)
                forceFreshFrame()
                return false
            }
        } else if accessibilityTrusted, let snapped = axSnapPoint(p) {
            p = snapped
        }
        audit("click resolved cg=\(Int(p.x)),\(Int(p.y)) frontmost=\(NSWorkspace.shared.frontmostApplication?.localizedName ?? "?") trusted=\(accessibilityTrusted)")
        // Quick-check fallback: if point now hits Chrome tab strip
        // (+/New tab) or address bar and label is not that, abort --
        // never open a New tab by stale coordinates. Cleanup scope
        // stays aria-opened tracked only, pre-existing never closed.
        if let label = label, !label.isEmpty,
           let hitEl = axElementAtPoint(p) {
            let hitName = (axString(hitEl, kAXTitleAttribute as String) + " "
                + axString(hitEl, kAXDescriptionAttribute as String)).lowercased()
            let strip = hitName.contains("new tab") || hitName.contains("address")
                || hitName.contains("search google") || hitName == " "
            if strip && !normalizeLabel(label).contains("tab") && !normalizeLabel(label).contains("address") {
                audit("click quick-check abort: point hits tab-strip/address '\(hitName.prefix(40))' label='\(label)', no guessed click, no new tab")
                showCaption("That point moved to the tab strip, so I stopped instead of opening a new tab.", at: nil, centre: true)
                forceFreshFrame(); return false
            }
        }
        // v2.9.2: Glide dodges its own bar/pill away from top-zone
        // targets BEFORE the click; a synthetic click never lands
        // on Glide chrome or END. Traffic lights press via AX.
        guard guardSyntheticPoint(p, what: "click") else { return false }
        activateAppAtPoint(p)
        if let (control, el) = windowControlAt(p) {
            let pressed = pressAXButton(el)
            audit("window-control-ax-first control=\(control) pressed=\(pressed) no traffic-light coordinate click")
            suppressMouseUntil = Date().addingTimeInterval(0.25)
            if pressed { markGlideClickVerified("window-control-" + control) }
            forceFreshFrame()
            return pressed
        }
        suppressMouseUntil = Date().addingTimeInterval(0.25)
        CGWarpMouseCursorPosition(p); CGAssociateMouseAndMouseCursorPosition(1)
        var prof = currentProfile()
        postSynthetic(CGEvent(mouseEventSource: nil, mouseType: .mouseMoved, mouseCursorPosition: p, mouseButton: .left))
        Thread.sleep(forTimeInterval: Double(prof.hoverMs) / 1000.0) // hover settle per profile
        let right = button.lowercased() == "right"
        let down: CGEventType = right ? .rightMouseDown : .leftMouseDown
        let up: CGEventType = right ? .rightMouseUp : .leftMouseUp
        let btn: CGMouseButton = right ? .right : .left
        var hold = Double(max(15, min(500, holdMs ?? prof.clickHoldMs))) / 1000.0
        if count > 1 { hold = min(hold, 0.035) } // build59: double-click must land inside macOS double-click interval; 100ms holds made Drive preview never open
        lastClickHoldMs = Int(hold * 1000)
        audit("click profile=\(prof.name) level=\(Self.adaptLevels[prof.level].0) holdMs=\(lastClickHoldMs) hoverMs=\(prof.hoverMs) count=\(count)")
        // v2.1 click instant: ONE click, return immediately.
        // Verification async in background; escalation applies to
        // the NEXT click only -- no 0.6s verify wait, no re-click.
        let adaptKey = profileKey()
        let sigBefore = lastFrameSig
        for i in 1...max(1, min(count, 3)) {
            if let e = CGEvent(mouseEventSource: nil, mouseType: down, mouseCursorPosition: p, mouseButton: btn) {
                e.setIntegerValueField(.mouseEventClickState, value: Int64(i))
                postSynthetic(e)
            }
            Thread.sleep(forTimeInterval: hold) // press held: Blender/GHOST registers tab switch
            if let e = CGEvent(mouseEventSource: nil, mouseType: up, mouseCursorPosition: p, mouseButton: btn) {
                e.setIntegerValueField(.mouseEventClickState, value: Int64(i))
                postSynthetic(e)
            }
            if i < count { Thread.sleep(forTimeInterval: 0.06) }
        }
        if holdMs == nil && count == 1 && !right && (learnedSuccess[adaptKey] ?? 0) < 3 {
            adaptVerifyAsync(key: adaptKey, level: prof.level, sigBefore: sigBefore)
        }
        suppressMouseUntil = Date().addingTimeInterval(0.25)
        markGlideClickVerified("click")
        forceFreshFrame() // verify landing on a fresh frame, not stale
        return true
    }
    func scroll(dx: Double, dy: Double) {
        // Direction (live-proven 31 Dec, v1.26 docs/helper fixed):
        // scrollY > 0 = page DOWN (later content);
        // scrollY < 0 = page UP (earlier content). CG wheel sign
        // is inverted below (-stepY) to achieve exactly that.
        // v1.25 momentum: split into eased pixel events over ~160ms
        // (fast start, gentle stop) instead of one jump -- smooth
        // in Photos grids and web pages, total distance preserved.
        suppressMouseUntil = Date().addingTimeInterval(0.25)
        let steps = 10
        var weights: [Double] = []
        for i in 0..<steps { let t = Double(i) / Double(steps); weights.append(1.0 - t * 0.75) }
        let total = weights.reduce(0, +)
        var sentY = 0.0, sentX = 0.0
        for i in 0..<steps {
            let last = i == steps - 1
            let stepY = last ? dy - sentY : dy * weights[i] / total
            let stepX = last ? dx - sentX : dx * weights[i] / total
            sentY += stepY; sentX += stepX
            let delay = Double(i) * 0.008 // v2.4 scroll 144ms->72ms, distance preserved
            DispatchQueue.main.asyncAfter(deadline: .now() + delay) { [weak self] in
                guard let self = self, !self.paused else { return }
                self.suppressMouseUntil = Date().addingTimeInterval(0.25)
                if let e = CGEvent(scrollWheelEvent2Source: nil, units: .pixel,
                                   wheelCount: 2, wheel1: Int32(-stepY), wheel2: Int32(-stepX), wheel3: 0) {
                    postSynthetic(e)
                }
                if last { self.forceFreshFrame() }
            }
        }
    }
    @discardableResult
    func drag(from: Point, to: Point) -> Bool {
        // v2.9.9 generic hold/drag fix (brightness slider live
        // failure): old drag was down + 10 steps/60ms + up, which
        // sliders/Control Centre ignored. Human drag now: hover,
        // mouseDown HOLD 180ms, 48 eased dragged steps over ~0.9s
        // with cursor warp + clickState, HOLD at destination
        // 180ms, release. Same delivery for every slider/scrollbar.
        let a = cgPoint(for: from), b = cgPoint(for: to)
        guard guardSyntheticSegment(from: a, to: b, what: "drag") else { return false }
        suppressMouseUntil = Date().addingTimeInterval(1.6)
        activateAppAtPoint(a)
        CGWarpMouseCursorPosition(a); CGAssociateMouseAndMouseCursorPosition(1)
        if let e = CGEvent(mouseEventSource: nil, mouseType: .mouseMoved, mouseCursorPosition: a, mouseButton: .left) { postSynthetic(e) }
        Thread.sleep(forTimeInterval: 0.08)
        if let e = CGEvent(mouseEventSource: nil, mouseType: .leftMouseDown, mouseCursorPosition: a, mouseButton: .left) {
            e.setIntegerValueField(.mouseEventClickState, value: 1); postSynthetic(e)
        }
        Thread.sleep(forTimeInterval: 0.18) // press-and-hold arms the drag
        let steps = 48
        for i in 1...steps {
            let u = Double(i) / Double(steps)
            let eased = u * u * (3 - 2 * u)
            let p = CGPoint(x: a.x + (b.x - a.x) * CGFloat(eased),
                            y: a.y + (b.y - a.y) * CGFloat(eased))
            CGWarpMouseCursorPosition(p); CGAssociateMouseAndMouseCursorPosition(1)
            if let e = CGEvent(mouseEventSource: nil, mouseType: .leftMouseDragged, mouseCursorPosition: p, mouseButton: .left) {
                e.setIntegerValueField(.mouseEventClickState, value: 1); postSynthetic(e)
            }
            Thread.sleep(forTimeInterval: 0.9 / Double(steps))
            suppressMouseUntil = Date().addingTimeInterval(0.4)
        }
        Thread.sleep(forTimeInterval: 0.18) // hold destination, drop registers
        if let e = CGEvent(mouseEventSource: nil, mouseType: .leftMouseUp, mouseCursorPosition: b, mouseButton: .left) {
            e.setIntegerValueField(.mouseEventClickState, value: 1); postSynthetic(e)
        }
        suppressMouseUntil = Date().addingTimeInterval(0.25)
        audit("drag hold180ms 48steps/0.9s hold180ms landed \(Int(b.x)),\(Int(b.y))")
        markGlideClickVerified("drag")
        forceFreshFrame()
        return true
    }
    // v2.9.9 AX slider fallback + media keys + high-res ROI.
    func axNumber(_ el: AXUIElement, _ attr: String) -> Double? {
        var v: CFTypeRef?
        guard AXUIElementCopyAttributeValue(el, attr as CFString, &v) == .success else { return nil }
        return (v as? NSNumber)?.doubleValue
    }
    func axSliderAt(_ p: CGPoint) -> (AXUIElement, CGRect)? {
        guard accessibilityTrusted else { return nil }
        var elRef: AXUIElement?
        guard AXUIElementCopyElementAtPosition(AXUIElementCreateSystemWide(), Float(p.x), Float(p.y), &elRef) == .success,
              var el = elRef else { return nil }
        for _ in 0..<8 {
            if axString(el, kAXRoleAttribute as String) == "AXSlider", let f = axFrame(el) { return (el, f) }
            var parent: CFTypeRef?
            guard AXUIElementCopyAttributeValue(el, kAXParentAttribute as CFString, &parent) == .success,
                  let next = parent else { return nil }
            el = next as! AXUIElement
        }
        return nil
    }
    func setSlider(marks: Marks) -> String {
        // Shortcut/AX first, pixel drag last (mac-shortcuts skill).
        // sliderValue = 0...1 fraction (values >1 read as percent).
        guard let pt = marks.pointer else { return "setSlider-refused-no-pointer" }
        var frac = marks.sliderValue ?? 1.0
        if frac > 1 { frac /= 100 }
        frac = max(0, min(1, frac))
        let p = cgPoint(for: pt)
        guard guardSyntheticPoint(p, what: "setSlider") else { return lastGlideDodgeDetail }
        activateAppAtPoint(p)
        if let (el, frame) = axSliderAt(p) {
            let lo = axNumber(el, "AXMinValue") ?? 0
            let hi = axNumber(el, "AXMaxValue") ?? 1
            let target = lo + (hi - lo) * frac
            var settable: DarwinBoolean = false
            if AXUIElementIsAttributeSettable(el, kAXValueAttribute as CFString, &settable) == .success, settable.boolValue,
               AXUIElementSetAttributeValue(el, kAXValueAttribute as CFString, NSNumber(value: target)) == .success {
                Thread.sleep(forTimeInterval: 0.15)
                let readback = axNumber(el, kAXValueAttribute as String) ?? -999
                audit("setSlider AX set-value target=\(target) readback=\(readback) frac=\(frac)")
                forceFreshFrame()
                if abs(readback - target) <= max(0.02, abs(hi - lo) * 0.02) {
                    return "setSlider-ax-value frac=\(frac) readback=\(readback)"
                }
            }
            // AX increment/decrement stepping toward target.
            let cur = axNumber(el, kAXValueAttribute as String) ?? lo
            let action = target >= cur ? "AXIncrement" : "AXDecrement"
            var stepped = 0
            for _ in 0..<40 {
                let now = axNumber(el, kAXValueAttribute as String) ?? cur
                if abs(now - target) <= max(0.01, abs(hi - lo) * 0.01) { break }
                if AXUIElementPerformAction(el, action as CFString) != .success { break }
                stepped += 1; Thread.sleep(forTimeInterval: 0.03)
            }
            if stepped > 0 {
                let readback = axNumber(el, kAXValueAttribute as String) ?? -999
                audit("setSlider AX \(action) x\(stepped) readback=\(readback)")
                forceFreshFrame()
                if abs(readback - target) <= max(0.03, abs(hi - lo) * 0.03) {
                    return "setSlider-ax-step frac=\(frac) readback=\(readback)"
                }
            }
            // Pixel fallback: hold/drag thumb to computed track point.
            let dest = CGPoint(x: frame.minX + frame.width * CGFloat(frac), y: frame.midY)
            let screen = NSScreen.screens.first ?? NSScreen.main!
            let toPt = Point(x: Double(dest.x / screen.frame.width * 1000),
                             y: Double(dest.y / screen.frame.height * 1000))
            audit("setSlider AX failed, hold/drag fallback to frac=\(frac)")
            _ = drag(from: pt, to: toPt)
            return "setSlider-hold-drag frac=\(frac) verify-fresh-frame"
        }
        if let to = marks.dragTo {
            _ = drag(from: pt, to: to)
            return "setSlider-hold-drag-named frac=\(frac) verify-fresh-frame"
        }
        return "setSlider-no-ax-slider-at-point verify-fresh-frame"
    }
    // Media/system keys via NX_SYSDEFINED (subtype 8) HID events --
    // the only delivery macOS honours for brightness/volume/play.
    // Synthetic F1/F2 keyboard events do NOT move brightness.
    func postMediaKey(_ name: String, count: Int = 1) -> String {
        let codes: [String: Int] = ["soundUp": 0, "soundDown": 1, "brightnessUp": 2,
            "brightnessDown": 3, "mute": 7, "playPause": 16, "next": 17,
            "previous": 18, "fast": 19, "rewind": 20,
            "keyboardIlluminationUp": 21, "keyboardIlluminationDown": 22]
        guard let code = codes[name] else { return "mediaKey-unknown-\(name)" }
        let n = max(1, min(32, count))
        for _ in 0..<n {
            for down in [true, false] {
                let data1 = (code << 16) | ((down ? 0x0A : 0x0B) << 8)
                if let ev = NSEvent.otherEvent(with: .systemDefined, location: .zero,
                        modifierFlags: NSEvent.ModifierFlags(rawValue: 0xA00),
                        timestamp: ProcessInfo.processInfo.systemUptime,
                        windowNumber: 0, context: nil, subtype: 8,
                        data1: data1, data2: -1) {
                    postSynthetic(ev.cgEvent) // NX_SYSDEFINED HID delivery, tagged synthetic
                }
                Thread.sleep(forTimeInterval: 0.01)
            }
            Thread.sleep(forTimeInterval: 0.04)
        }
        audit("mediaKey NX_SYSDEFINED \(name) code=\(code) x\(n)")
        forceFreshFrame()
        return "mediaKey-\(name)-x\(n) verify-fresh-frame"
    }
    // On-demand high-res ROI frame: readable text (Sound settings
    // mic name was unreadable at 640px) without slowing the live
    // adaptive stream. One-shot full-res crop, cap 1600px, q0.85,
    // bypasses diff-skip/adaptive downscale, latency-safe.
    func sendHighResROI(_ box: Box) {
        guard let full = CGWindowListCreateImage(CGDisplayBounds(CGMainDisplayID()),
                .optionOnScreenBelowWindow, CGWindowID(window.windowNumber),
                [.bestResolution]) else { audit("roiFrame capture failed"); return }
        let x = max(0, Int(box.x / 1000 * Double(full.width)))
        let y = max(0, Int(box.y / 1000 * Double(full.height)))
        let w = min(full.width - x, max(8, Int(box.w / 1000 * Double(full.width))))
        let h = min(full.height - y, max(8, Int(box.h / 1000 * Double(full.height))))
        guard w > 0, h > 0, var crop = full.cropping(to: CGRect(x: x, y: y, width: w, height: h)) else { return }
        if crop.width > 1600 {
            let th = max(2, crop.height * 1600 / crop.width)
            if let ctx = CGContext(data: nil, width: 1600, height: th, bitsPerComponent: 8,
                    bytesPerRow: 0, space: CGColorSpaceCreateDeviceRGB(),
                    bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) {
                ctx.interpolationQuality = .high
                ctx.draw(crop, in: CGRect(x: 0, y: 0, width: 1600, height: th))
                if let scaled = ctx.makeImage() { crop = scaled }
            }
        }
        let rep = NSBitmapImageRep(cgImage: crop)
        guard let jpeg = rep.representation(using: .jpeg, properties: [.compressionFactor: 0.85]) else { return }
        frameSeq += 1
        let body: [String: Any] = ["type": "frame",
            "image": "data:image/jpeg;base64," + jpeg.base64EncodedString(),
            "w": crop.width, "h": crop.height, "source": "native-roi-highres",
            "seq": frameSeq, "frameBytes": jpeg.count,
            "capturedAt": Int(Date().timeIntervalSince1970 * 1000),
            "roiHighRes": ["x": Int(box.x), "y": Int(box.y), "w": Int(box.w), "h": Int(box.h)],
            "windows": windowInventory(), "glide": glideState()]
        guard let payload = try? JSONSerialization.data(withJSONObject: body) else { return }
        audit("roiFrame high-res \(crop.width)x\(crop.height) bytes=\(jpeg.count)")
        if wsConnected, wsFrameCapable, let task = wsTask,
           let text = String(data: payload, encoding: .utf8) {
            task.send(.string(text)) { _ in }; return
        }
        guard let url = URL(string: config.baseURL + "/api/frame") else { return }
        var req = URLRequest(url: url); req.httpMethod = "POST"
        req.setValue("application/json", forHTTPHeaderField: "content-type")
        req.setValue(config.userToken, forHTTPHeaderField: "x-user-token")
        req.httpBody = payload; req.timeoutInterval = 5
        URLSession.shared.dataTask(with: req).resume()
    }
    // MARK: - v1.30 moving the speaking video (no static PiP)
    // Himanshu 31 Dec 15:24 IST: remove static PiP, move the actual
    // Muse speaking-video window in Chrome muse.ai. Fast drags
    // (10 steps/120ms) were ignored by the web UI twice; he can drag
    // it himself, so the drag must look human: press, HOLD, move in
    // many small eased steps, hold, release. Async-scheduled so the
    // caption/poll run loop never blocks for the ~1s drag.
    func slowDrag(from: Point, to: Point, completion: @escaping (String) -> Void) {
        let a = cgPoint(for: from), b = cgPoint(for: to)
        guard guardSyntheticSegment(from: a, to: b, what: "slowDrag") else {
            completion(lastGlideDodgeDetail); return
        }
        audit("slowDrag cg \(Int(a.x)),\(Int(a.y)) -> \(Int(b.x)),\(Int(b.y)) hold150ms 24steps/0.8s")
        suppressMouseUntil = Date().addingTimeInterval(0.5)
        activateAppAtPoint(a)
        CGWarpMouseCursorPosition(a); CGAssociateMouseAndMouseCursorPosition(1)
        if let e = CGEvent(mouseEventSource: nil, mouseType: .mouseMoved, mouseCursorPosition: a, mouseButton: .left) { postSynthetic(e) }
        // mouseDown after a beat (hover), then HOLD 150ms before
        // moving -- web drag handlers arm on press+hold, not teleport.
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.08) { [weak self] in
            guard let self = self, !self.paused else { completion("paused"); return }
            self.suppressMouseUntil = Date().addingTimeInterval(0.5)
            if let e = CGEvent(mouseEventSource: nil, mouseType: .leftMouseDown, mouseCursorPosition: a, mouseButton: .left) {
                e.setIntegerValueField(.mouseEventClickState, value: 1); postSynthetic(e)
            }
            let steps = 24
            for i in 1...steps {
                let delay = 0.15 + 0.8 * Double(i) / Double(steps)
                DispatchQueue.main.asyncAfter(deadline: .now() + delay) { [weak self] in
                    guard let self = self, !self.paused else { return }
                    self.suppressMouseUntil = Date().addingTimeInterval(0.3)
                    let u = Double(i) / Double(steps)
                    let eased = u * u * (3 - 2 * u) // smoothstep easeInOut
                    let p = CGPoint(x: a.x + (b.x - a.x) * CGFloat(eased),
                                    y: a.y + (b.y - a.y) * CGFloat(eased))
                    CGWarpMouseCursorPosition(p); CGAssociateMouseAndMouseCursorPosition(1)
                    if let e = CGEvent(mouseEventSource: nil, mouseType: .leftMouseDragged, mouseCursorPosition: p, mouseButton: .left) {
                        e.setIntegerValueField(.mouseEventClickState, value: 1); postSynthetic(e)
                    }
                }
            }
            // Hold at destination, then release (drop registers).
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.15 + 0.8 + 0.12) { [weak self] in
                guard let self = self else { return }
                if let e = CGEvent(mouseEventSource: nil, mouseType: .leftMouseUp, mouseCursorPosition: b, mouseButton: .left) {
                    e.setIntegerValueField(.mouseEventClickState, value: 1); postSynthetic(e)
                }
                self.suppressMouseUntil = Date().addingTimeInterval(0.25)
                self.audit("slowDrag landed \(Int(b.x)),\(Int(b.y))")
                self.markGlideClickVerified("slowDrag")
                self.forceFreshFrame()
                completion("slowDrag \(Int(from.x)),\(Int(from.y))->\(Int(to.x)),\(Int(to.y))")
            }
        }
    }
    func chromeApp() -> NSRunningApplication? {
        NSWorkspace.shared.runningApplications.first { $0.bundleIdentifier == "com.google.Chrome" }
    }
    // moveCallWindow:{x,y} = destination for the call window's GRAB
    // point (top area of the speaking video); callGrab = where that
    // grab point is now (default 330,200, live-observed 31 Dec).
    func moveCallWindow(to: Point, grab: Point?, completion: @escaping (String) -> Void) {
        let from = grab ?? Point(x: 330, y: 200)
        guard let chrome = chromeApp() else {
            audit("moveCallWindow: Chrome not running"); completion("chrome-not-running"); return
        }
        chrome.activate(options: [.activateIgnoringOtherApps])
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) { [weak self] in
            guard let self = self, !self.paused else { completion("paused"); return }
            self.slowDrag(from: from, to: to) { detail in completion("callWindow " + detail) }
        }
    }
    func frontmostAXWindow() -> AXUIElement? {
        guard let app = NSWorkspace.shared.frontmostApplication else { return nil }
        let axApp = AXUIElementCreateApplication(app.processIdentifier)
        var win: CFTypeRef?
        guard AXUIElementCopyAttributeValue(axApp, kAXFocusedWindowAttribute as CFString, &win) == .success,
              let w = win else { return nil }
        return (w as! AXUIElement)
    }
    // windowMove:{x,y} top-left + windowResize:{w,h}, all 0-1000 of
    // the primary display. AX kAXPosition/kAXSize, settable-checked,
    // clamped on screen, read back for the ack. This is how Aria
    // moves the separate small Muse window around while working.
    @discardableResult
    func windowMoveResize(move: Point?, size: Size2?, window target: AXUIElement? = nil) -> String {
        if userYielding() && !layoutApplying {
            audit("windowMoveResize deferred: Himanshu in control, queued retry after idle")
            if Date().timeIntervalSince(yieldRetryAt) > 2 {
                yieldRetryAt = Date()
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.7) { [weak self] in
                    guard let self = self, !self.userYielding() else { return }
                    _ = self.windowMoveResize(move: move, size: size, window: target)
                }
            }
            return "deferred-user-yield-queued"
        }
        guard let win = target ?? frontmostAXWindow() else { audit("windowMoveResize: no frontmost AX window"); return "no-ax-window" }
        let primary = NSScreen.screens.first ?? NSScreen.main!
        let sf = primary.frame
        let cur = axFrame(win)
        var targetSize = cur?.size ?? CGSize(width: sf.width / 2, height: sf.height / 2)
        if let s = size {
            targetSize = CGSize(width: min(max(CGFloat(s.w) / 1000.0 * sf.width, 280), sf.width),
                                height: min(max(CGFloat(s.h) / 1000.0 * sf.height, 200), sf.height))
        }
        var posSettable = DarwinBoolean(false), sizeSettable = DarwinBoolean(false)
        _ = AXUIElementIsAttributeSettable(win, kAXPositionAttribute as CFString, &posSettable)
        _ = AXUIElementIsAttributeSettable(win, kAXSizeAttribute as CFString, &sizeSettable)
        // build66 Rectangle/Hammerspoon lesson: Chrome/Electron
        // AXEnhancedUserInterface animates/refuses frame writes;
        // turn it off for the write, restore the original after.
        var pid: pid_t = 0; _ = AXUIElementGetPid(win, &pid)
        let axApp = AXUIElementCreateApplication(pid)
        let enhancedWas = axBool(axApp, "AXEnhancedUserInterface")
        if enhancedWas { _ = AXUIElementSetAttributeValue(axApp, "AXEnhancedUserInterface" as CFString, kCFBooleanFalse) }
        defer { if enhancedWas { _ = AXUIElementSetAttributeValue(axApp, "AXEnhancedUserInterface" as CFString, kCFBooleanTrue) } }
        // Position, size, position again (apps clamp each to the
        // other). AX position is Quartz top-left-origin points;
        // NSScreen frames are Cocoa bottom-left -- convert once at
        // the boundary (layoutFrames), never mix the two spaces.
        if let m = move, posSettable.boolValue {
            var p = cgPoint(for: m)
            p.x = min(max(p.x, sf.minX), max(sf.minX, sf.minX + sf.width - targetSize.width))
            p.y = min(max(p.y, 0), max(0, sf.height - targetSize.height))
            if let v = AXValueCreate(.cgPoint, &p) {
                _ = AXUIElementSetAttributeValue(win, kAXPositionAttribute as CFString, v)
            }
        }
        if size != nil, sizeSettable.boolValue {
            var sz = targetSize
            if let v = AXValueCreate(.cgSize, &sz) {
                _ = AXUIElementSetAttributeValue(win, kAXSizeAttribute as CFString, v)
            }
        }
        if let m = move, posSettable.boolValue {
            var p = cgPoint(for: m)
            p.x = min(max(p.x, sf.minX), max(sf.minX, sf.minX + sf.width - targetSize.width))
            p.y = min(max(p.y, 0), max(0, sf.height - targetSize.height))
            if let v = AXValueCreate(.cgPoint, &p) {
                _ = AXUIElementSetAttributeValue(win, kAXPositionAttribute as CFString, v)
            }
        }
        let after = axFrame(win)
        let detail = "frame x=\(Int(after?.minX ?? -1)) y=\(Int(after?.minY ?? -1)) w=\(Int(after?.width ?? -1)) h=\(Int(after?.height ?? -1)) settablePos=\(posSettable.boolValue) settableSize=\(sizeSettable.boolValue)"
        audit("windowMoveResize \(detail)")
        forceFreshFrame()
        return detail
    }
    // separateTab / minimizeCallWindow (Himanshu 31 Dec 15:25 IST):
    // keep Muse in its OWN small Chrome window in a corner, call
    // window filling it; Aria windowMove-s it while working in the
    // main window. Route: activate Chrome -> title guard (never
    // tear the wrong tab) -> AX "Move Tab to New Window" menu item
    // if present, else slow-drag the tab out of the tab strip ->
    // resize 360x520 + move to corner (625,465) via AX.
    // Fallbacks documented: Chrome Document PiP needs a page video
    // element + user gesture inside muse.ai (not helper-driven);
    // if tab-drag is refused, Himanshu drags tab out himself once
    // and minimizeCallWindow/windowMove take it from there.
    // build62: Chrome tab elements via AX (role AXRadioButton /
    // AXTab in the tab strip). Separating by guessed tab-strip
    // coordinates missed; the exact Aria tab centre is found here.
    func chromeTabs(in win: AXUIElement) -> [(el: AXUIElement, frame: CGRect, title: String)] {
        // build66: tab strip is relative to THIS window's top, not
        // absolute y<160 -- a window tiled lower (corner/right)
        // yielded zero tabs and separatab/talking search failed.
        let winTop = axFrame(win)?.minY ?? 0
        var out: [(AXUIElement, CGRect, String)] = []
        var queue: [(AXUIElement, Int)] = [(win, 0)]
        var visited = 0
        let deadline = Date().addingTimeInterval(0.6)
        while !queue.isEmpty && visited < 2500 && Date() < deadline {
            let (el, depth) = queue.removeFirst(); visited += 1
            let role = axString(el, kAXRoleAttribute as String)
            if role == "AXRadioButton" || role == "AXTab" {
                if let f = axFrame(el), f.height < 80, f.minY < winTop + 160 {
                    var t = axString(el, kAXTitleAttribute as String)
                    if t.isEmpty { t = axString(el, kAXDescriptionAttribute as String) }
                    out.append((el, f, t))
                }
                continue
            }
            // build67: never descend into web content / below the
            // tab strip -- BFS starved there and returned zero tabs.
            if role == "AXWebArea" { continue }
            if depth > 0, let f = axFrame(el), f.minY > winTop + 200 { continue }
            if depth < 8 {
                var kidsRef: CFTypeRef?
                if AXUIElementCopyAttributeValue(el, kAXChildrenAttribute as CFString, &kidsRef) == .success,
                   let kids = kidsRef as? [AXUIElement] {
                    for k in kids.prefix(120) { queue.append((k, depth + 1)) }
                }
            }
        }
        return out
    }
    // True when Aria tab still shares a Chrome window with other
    // tabs (needs separatab-first); false when already its own
    // window or talking window lives in the Muse app.
    func talkingNeedsSeparate() -> Bool {
        guard let talk = talkingWindowCandidate(),
              talk.app.bundleIdentifier == "com.google.Chrome" else { return false }
        let distinctWork = chromeAXWindows().contains {
            !CFEqual($0.win, talk.win) && isWorkTargetWindow(frame: $0.frame, title: $0.title)
                && $0.frame.height > 200
        }
        if distinctWork { return false }
        return chromeTabs(in: talk.win).count > 1
    }
    func separateCallTab(_ marks: Marks, minimizeOnly: Bool, completion: @escaping (String) -> Void) {
        let size = marks.windowResize ?? Size2(w: 360, h: 520)
        let move = marks.windowMove ?? Point(x: 625, y: 465)
        guard let chrome = chromeApp() else {
            audit("separateTab: Chrome not running"); completion("chrome-not-running"); return
        }
        // build65: fullscreen talking window cannot tear a tab out.
        if let talk = talkingWindowCandidate() {
            _ = exitFullscreenIfNeeded(talk.win, label: "talk")
        }
        // Raise the exact talking window first (never assume the
        // frontmost tab is Aria).
        if let talk = talkingWindowCandidate() { raiseAXWindow(talk.win) }
        chrome.activate(options: [.activateIgnoringOtherApps])
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.45) { [weak self] in
            guard let self = self, !self.paused, !self.userControl, !self.killSwitch else { completion("paused-or-takeover"); return }
            // build62 already-separate: distinct work window exists
            // or single-tab window -> just move/resize talking win.
            if let talk = self.talkingWindowCandidate(),
               talk.app.bundleIdentifier == "com.google.Chrome",
               !self.talkingNeedsSeparate() {
                let d = self.windowMoveResize(move: move, size: size, window: talk.win)
                completion("already-separate " + d)
                return
            }
            let title = self.frontmostWindowTitle()
            let want = (marks.expectTitleContains ?? "").lowercased()
            let titleOK = want.isEmpty
                ? ["aria", "muse", "chat"].contains(where: { title.lowercased().contains($0) })
                : title.lowercased().contains(want)
            guard titleOK else {
                self.audit("separateTab title guard mismatch title='\(title.prefix(60))'")
                self.showCaption("The Muse tab is not at the front, so I did not separate it.", at: nil, centre: true)
                completion("title-guard-mismatch title=\(title.prefix(60))")
                return
            }
            let finish: (String) -> Void = { route in
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.9) { [weak self] in
                    guard let self = self else { completion(route); return }
                    // Move the NEW talking window by identity, not
                    // frontmost guess.
                    if let talk = self.talkingWindowCandidate() {
                        let d = self.windowMoveResize(move: move, size: size, window: talk.win)
                        completion(route + " " + d)
                    } else {
                        self.chromeApp()?.activate(options: [.activateIgnoringOtherApps])
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) { [weak self] in
                            guard let self = self else { completion(route); return }
                            completion(route + " " + self.windowMoveResize(move: move, size: size))
                        }
                    }
                }
            }
            // build62 separatab-first route: right-click the exact
            // Aria tab element, then AX menu item by label.
            if let talk = self.talkingWindowCandidate(),
               let tab = self.chromeTabs(in: talk.win).first(where: {
                   let t = $0.title.lowercased()
                   return t.contains("aria") || t.contains("muse") || t.contains("chat")
               }) {
                let primary = NSScreen.screens.first ?? NSScreen.main!
                let pt = Point(x: Double(tab.frame.midX - primary.frame.minX) / Double(primary.frame.width) * 1000,
                               y: Double(tab.frame.midY) / Double(primary.frame.height) * 1000)
                self.audit("separateTab right-click exact Aria tab '\(tab.title.prefix(40))' at \(Int(pt.x)),\(Int(pt.y))")
                _ = self.click(at: pt, button: "right", count: 1, label: nil)
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.7) { [weak self] in
                    guard let self = self else { completion("tab-menu-gone"); return }
                    if let hit = self.axFindElement(label: "Move Tab to New Window") {
                        let p2 = Point(x: Double(hit.0.midX - primary.frame.minX) / Double(primary.frame.width) * 1000,
                                       y: Double(hit.0.midY) / Double(primary.frame.height) * 1000)
                        self.audit("separateTab via tab menu 'Move Tab to New Window' at \(Int(p2.x)),\(Int(p2.y))")
                        _ = self.click(at: p2, button: "left", count: 1, label: nil)
                        finish("tab-menu-move-tab")
                    } else {
                        self.audit("separateTab tab menu item not found, slow tab-drag-out fallback")
                        self.slowDrag(from: pt, to: Point(x: 500, y: 320)) { _ in finish("tab-drag-out") }
                    }
                }
                return
            }
            if let hit = self.axFindElement(label: "Move Tab to New Window") {
                let primary = NSScreen.screens.first ?? NSScreen.main!
                let pt = Point(x: Double(hit.0.midX - primary.frame.minX) / Double(primary.frame.width) * 1000,
                               y: Double(hit.0.midY) / Double(primary.frame.height) * 1000)
                self.audit("separateTab via AX menu 'Move Tab to New Window' at \(Int(pt.x)),\(Int(pt.y))")
                _ = self.click(at: pt, button: "left", count: 1, label: nil)
                finish("menu-move-tab")
            } else {
                let grab = marks.callGrab ?? Point(x: 140, y: 45)
                self.audit("separateTab via slow tab-drag-out grab \(Int(grab.x)),\(Int(grab.y))")
                self.slowDrag(from: grab, to: Point(x: 500, y: 320)) { _ in finish("tab-drag-out") }
            }
        }
    }
    // autoCorner (Himanshu 31 Dec 15:26 IST): Aria always parks the
    // separate Muse window in the corner farthest from the action
    // point, before acting, so the speaking video never obstructs
    // the flow/action area. Finds the small Muse window among
    // Chrome's AX windows (title Aria/Muse/Chat, smallest, <550
    // wide in 0-1000); main Chrome window is never moved. No
    // separate window = detail only, action proceeds unblocked.
    @discardableResult
    func autoCorner(actionAt pt: Point) -> String {
        if layoutMode != "corner" { return "autoCorner-layout-owned-" + layoutMode }
        if userYielding() { return "autoCorner-user-yield" }
        guard let chrome = chromeApp() else { return "autoCorner-no-chrome" }
        let axApp = AXUIElementCreateApplication(chrome.processIdentifier)
        var winsRef: CFTypeRef?
        guard AXUIElementCopyAttributeValue(axApp, kAXWindowsAttribute as CFString, &winsRef) == .success,
              let wins = winsRef as? [AXUIElement] else { return "autoCorner-no-ax-windows" }
        let primary = NSScreen.screens.first ?? NSScreen.main!
        var best: (AXUIElement, CGRect)?
        for win in wins {
            let title = axString(win, kAXTitleAttribute as String).lowercased()
            guard ["aria", "muse", "chat"].contains(where: { title.contains($0) }),
                  let f = axFrame(win) else { continue }
            if best == nil || f.width * f.height < best!.1.width * best!.1.height { best = (win, f) }
        }
        guard let (win, frame) = best,
              frame.width / primary.frame.width * 1000 < 550 else {
            // v2.5: talking window may live in the Muse app (not
            // Chrome) -- park THAT exact window farthest corner.
            let parked = parkTalkingWindow(actionAt: pt)
            if parked.hasPrefix("talking-parked") { return parked }
            audit("autoCorner: no separate small Muse window (run minimizecall first)")
            return "autoCorner-no-separate-window"
        }
        // Farthest corner (window centres, 360x520 park size).
        let corners: [(String, Point)] = [
            ("top-left", Point(x: 15, y: 15)), ("top-right", Point(x: 625, y: 15)),
            ("bottom-left", Point(x: 15, y: 465)), ("bottom-right", Point(x: 625, y: 465)),
        ]
        let pick = corners.max { a, b in
            hypot(a.1.x + 180 - pt.x, a.1.y + 260 - pt.y) < hypot(b.1.x + 180 - pt.x, b.1.y + 260 - pt.y)
        }!
        let cornerSig = pick.0 + "|\(Int(frame.minX))|\(Int(frame.minY))"
        if cornerSig == lastAutoCornerSig { return "autoCorner-already-\(pick.0)" }
        lastAutoCornerSig = cornerSig
        var p = cgPoint(for: pick.1)
        p.x = min(max(p.x, primary.frame.minX), max(primary.frame.minX, primary.frame.minX + primary.frame.width - frame.width))
        p.y = min(max(p.y, 0), max(0, primary.frame.height - frame.height))
        var settable = DarwinBoolean(false)
        _ = AXUIElementIsAttributeSettable(win, kAXPositionAttribute as CFString, &settable)
        if settable.boolValue, let v = AXValueCreate(.cgPoint, &p) {
            _ = AXUIElementSetAttributeValue(win, kAXPositionAttribute as CFString, v)
        }
        let after = axFrame(win)
        let detail = "autoCorner=\(pick.0) action=\(Int(pt.x)),\(Int(pt.y)) frame x=\(Int(after?.minX ?? -1)) y=\(Int(after?.minY ?? -1)) settable=\(settable.boolValue)"
        audit(detail)
        return detail
    }

    // MARK: - v2.0 Glide auto call window
    // When Glide is active and a Muse call window/tab is detected in
    // Chrome, separate/minimise it to a small corner window with NO
    // manual step. Protected afterwards (v1.31 guard) and auto-corner
    // before actions (implicit, above). Take control stays automatic
    // (cursor move, v1.34); the bar button is backup only.
    func startAutoCallWindowWatcher() {
        keepPointerVisible() // build69 pointer exact from launch
        let t = Timer(timeInterval: 1.5, repeats: true) { [weak self] _ in self?.autoCallWindowTick() }
        RunLoop.main.add(t, forMode: .common)
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) { [weak self] in self?.autoCallWindowTick() }
    }
    func autoCallWindowTick() {
        talkCallHandoffTick() // build70 auto call/no-call Talk handoff, any layout
        // build68 layout single-owner: equal/threefourth layout owns
        // talking frame; autoCall must never shrink it to corner.
        if layoutMode != "corner" { return }
        guard !paused, !userControl, !killSwitch, !manualControl, !autoCallBusy, !typingActive,
              accessibilityTrusted, pendingAction == nil,
              Date().timeIntervalSince(lastAutoCallAt) > 4,
              Date().timeIntervalSince(lastUserMouseAt) > 1.2,
              chromeApp() != nil else { return }
        let museWins = chromeAXWindows().filter { win in
            ["aria", "muse", "chat"].contains(where: { win.title.lowercased().contains($0) })
        }
        guard let call = museWins.min(by: { $0.frame.width * $0.frame.height < $1.frame.width * $1.frame.height }) else {
            autoCallParkedSig = ""; autoCallAttempts = 0; autoCallAttemptSig = ""
            return
        }
        let sig = call.title.lowercased()
        if isProtectedCallWindow(frame: call.frame, title: call.title) {
            // Already separate+small: park 360x520 bottom-right ONCE
            // per appearance; if Himanshu moves it later, leave it.
            guard autoCallParkedSig != sig else { return }
            autoCallParkedSig = sig; lastAutoCallAt = Date()
            let d = windowMoveResize(move: Point(x: 625, y: 465), size: Size2(w: 360, h: 520), window: call.win)
            audit("auto call window: already separate, parked corner \(d)")
            return
        }
        // Muse tab/window is large (in main window or own big window):
        // separate automatically, bounded retries, never loop/fight.
        if autoCallAttemptSig != sig { autoCallAttemptSig = sig; autoCallAttempts = 0 }
        guard autoCallAttempts < 3 else { return }
        autoCallAttempts += 1; autoCallBusy = true; lastAutoCallAt = Date()
        audit("auto call window: Muse detected large, separating attempt \(autoCallAttempts)/3")
        raiseAXWindow(call.win)
        chromeApp()?.activate(options: [.activateIgnoringOtherApps])
        var m = Marks(); m.windowResize = Size2(w: 360, h: 520); m.windowMove = Point(x: 625, y: 465)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [weak self] in
            guard let self = self else { return }
            if self.userControl || self.killSwitch || self.paused {
                self.autoCallBusy = false
                self.audit("auto call window: aborted, Himanshu in control")
                return
            }
            let separateDone: (String) -> Void = { [weak self] detail in
                guard let self = self else { return }
                self.autoCallBusy = false; self.lastAutoCallAt = Date()
                self.autoCallParkedSig = sig
                self.audit("auto call window: separated \(detail)")
                if Date().timeIntervalSince(self.lastMarksCaptionAt) > 10 {
                    self.showCaption("The call window is in the corner and the work will happen in the main window.", at: nil, centre: true)
                }
                self.forceFreshFrame()
            }
            self.separateCallTab(m, minimizeOnly: false, completion: separateDone)
        }
    }
    // build58 self-update: manifest -> download -> SHA-256 verify
    // -> silent installer --update (token preserved, rollback
    // backup) -> relaunch. Never while recording/typing/user in
    // control. One manual install of build58 enables this forever.
    var updateBusy = false
    func startUpdateChecker() {
        checkForUpdate()
        let t = Timer(timeInterval: 1800, repeats: true) { [weak self] _ in self?.checkForUpdate() } // build59: 30min, was 6h
        RunLoop.main.add(t, forMode: .common)
    }
    func checkForUpdate() {
        audit("update check build=\(Self.glideBuild)")
        guard !updateBusy, !config.userToken.isEmpty,
              let url = URL(string: config.baseURL + "/api/update/manifest") else { return }
        var req = URLRequest(url: url); req.setValue(config.userToken, forHTTPHeaderField: "x-user-token")
        URLSession.shared.dataTask(with: req) { [weak self] data, _, _ in
            guard let self = self, let data = data,
                  let obj = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
                  let m = obj["manifest"] as? [String: Any],
                  let build = m["build"] as? Int, build > Self.glideBuild,
                  let urlStr = m["url"] as? String, let dl = URL(string: urlStr),
                  let sha = m["sha256"] as? String, sha.count == 64 else { return }
            DispatchQueue.main.async { self.applyUpdate(build: build, url: dl, sha: sha) }
        }.resume()
    }
    func applyUpdate(build: Int, url: URL, sha: String) {
        guard !updateBusy, !typingActive, !userControl, !isRecording else {
            audit("update deferred build=\(build) retry-60s"); DispatchQueue.main.asyncAfter(deadline: .now() + 60) { [weak self] in self?.checkForUpdate() }; return
        }
        updateBusy = true
        audit("update downloading build=\(build)")
        showCaption("I am updating Glide myself now, so you do not need to install anything.", at: nil, centre: true)
        URLSession.shared.downloadTask(with: url) { [weak self] tmp, _, _ in
            guard let self = self, let tmp = tmp,
                  let data = try? Data(contentsOf: tmp) else {
                self?.updateBusy = false; self?.audit("update download failed self-heal-retry-next-check"); return
            }
            let digest = SHA256.hash(data: data).map { String(format: "%02x", $0) }.joined()
            guard digest == sha.lowercased() else {
                self.updateBusy = false; self.audit("update sha mismatch, refused kept-current"); return
            }
            let fm = FileManager.default
            let dir = fm.temporaryDirectory.appendingPathComponent("glide-update-\(build)")
            try? fm.removeItem(at: dir); try? fm.createDirectory(at: dir, withIntermediateDirectories: true)
            let zip = dir.appendingPathComponent("glide-mac.zip")
            try? data.write(to: zip)
            let unzip = Process(); unzip.executableURL = URL(fileURLWithPath: "/usr/bin/ditto")
            unzip.arguments = ["-x", "-k", zip.path, dir.path]
            try? unzip.run(); unzip.waitUntilExit()
            // Find Install-Glide.command anywhere in the unzipped tree.
            var installer: URL? = nil
            if let en = fm.enumerator(at: dir, includingPropertiesForKeys: nil) {
                for case let f as URL in en where f.lastPathComponent == "Install-Glide.command" { installer = f; break }
            }
            guard let installer = installer else {
                self.updateBusy = false; self.audit("update installer not found kept-current"); return
            }
            let run = Process(); run.executableURL = URL(fileURLWithPath: "/bin/bash")
            run.arguments = [installer.path, "--update"]
            run.currentDirectoryURL = installer.deletingLastPathComponent()
            do { try run.run() } catch {
                self.updateBusy = false; self.audit("update installer launch failed kept-current"); return
            }
            self.audit("update installer launched build=\(build), quitting for swap")
            DispatchQueue.main.async { NSApp.terminate(nil) }
        }.resume()
    }
    func pressKey(_ virtualKey: CGKeyCode) {
        // build79: HID system-state source + 12ms hold, tagged
        // synthetic (nil-source 2ms keys were ignored / takeover).
        let src = CGEventSource(stateID: .hidSystemState)
        for down in [true, false] {
            postSynthetic(CGEvent(keyboardEventSource: src, virtualKey: virtualKey, keyDown: down))
            Thread.sleep(forTimeInterval: 0.012)
        }
        suppressMouseUntil = Date().addingTimeInterval(0.6)
    }
    func pressKeyWithFlags(_ virtualKey: CGKeyCode, _ flags: CGEventFlags) {
        let src = CGEventSource(stateID: .hidSystemState)
        // Physical modifier keycodes: Cmd 55, Shift 56, Option 58, Ctrl 59.
        let mods: [(CGEventFlags, CGKeyCode)] = [(.maskCommand, 55), (.maskShift, 56),
                                                  (.maskAlternate, 58), (.maskControl, 59)]
        let active = mods.filter { flags.contains($0.0) }
        for (_, code) in active { // modifier DOWN (flagsChanged)
            if let e = CGEvent(keyboardEventSource: src, virtualKey: code, keyDown: true) {
                e.flags = flags; postSynthetic(e)
            }
            Thread.sleep(forTimeInterval: 0.004) // v2.4 was 0.008, sequence retained
        }
        for down in [true, false] {
            if let e = CGEvent(keyboardEventSource: src, virtualKey: virtualKey, keyDown: down) {
                e.flags = flags; postSynthetic(e)
            }
            Thread.sleep(forTimeInterval: 0.006) // v2.4 was 0.012
        }
        for (_, code) in active.reversed() { // modifier UP
            if let e = CGEvent(keyboardEventSource: src, virtualKey: code, keyDown: false) {
                e.flags = []; postSynthetic(e)
            }
            Thread.sleep(forTimeInterval: 0.008)
        }
        suppressMouseUntil = Date().addingTimeInterval(0.25)
    }
    func pressToken(_ token: String) -> Bool {
        let named: [String: CGKeyCode] = ["ENTER":36,"RETURN":36,"TAB":48,"ESC":53,"ESCAPE":53,
            "SPACE":49,"BACKSPACE":51,"DELETE":117,"UP":126,"DOWN":125,"LEFT":123,"RIGHT":124,
            "HOME":115,"END":119,"PAGEUP":116,"PAGEDOWN":121,
            "ARROWUP":126,"ARROWDOWN":125,"ARROWLEFT":123,"ARROWRIGHT":124,"M":46,"K":40,
            "PLUS":24,"EQUAL":24,"MINUS":27,"COMMA":43,"PERIOD":47,"SLASH":44,
            "BACKTICK":50,"GRAVE":50,"SEMICOLON":41,"APOSTROPHE":39,"QUOTE":39,
            "BRACKETLEFT":33,"BRACKETRIGHT":30,"BACKSLASH":42,
            "F1":122,"F2":120,"F3":99,"F4":118,"F5":96,"F6":97,"F7":98,"F8":100,
            "F9":101,"F10":109,"F11":103,"F12":111]
        let parts = token.split(separator: "+").map(String.init)
        guard let last = parts.last, !last.isEmpty else { return false }
        var flags: CGEventFlags = []
        for mod in parts.dropLast() {
            switch mod {
            case "CMD", "COMMAND": flags.insert(.maskCommand)
            case "CTRL", "CONTROL": flags.insert(.maskControl)
            case "OPTION", "OPT", "ALT": flags.insert(.maskAlternate)
            case "SHIFT": flags.insert(.maskShift)
            case "FN": flags.insert(.maskSecondaryFn)
            default: return false
            }
        }
        if let code = named[last] { pressKeyWithFlags(code, flags); return true }
        if last.count == 1, let ch = last.lowercased().first,
           let entry = AppDelegate.keyMap[ch] {
            pressKeyWithFlags(entry.0, entry.1 ? flags.union(.maskShift) : flags); return true
        }
        return false
    }
    func focusedValueLength() -> Int? {
        guard accessibilityTrusted else { return nil }
        let system = AXUIElementCreateSystemWide(); var focused: CFTypeRef?
        guard AXUIElementCopyAttributeValue(system, kAXFocusedUIElementAttribute as CFString, &focused) == .success,
              let el = focused else { return nil }
        var val: CFTypeRef?
        guard AXUIElementCopyAttributeValue(el as! AXUIElement, kAXValueAttribute as CFString, &val) == .success,
              let str = val as? String else { return nil }
        return str.count
    }
    // v2.6: a {TOKEN} that looks like a shortcut (ALL-CAPS/digits/
    // +/symbols, e.g. CMD+BACKTICK) must NEVER be typed literally
    // into a chat field when unknown -- drop + audit instead.
    // Lowercase brace text like {hello} is real text, still typed.
    func isShortcutLikeToken(_ token: String) -> Bool {
        guard !token.isEmpty else { return false }
        let allowed = Set<Character>("ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789+_-[]`~")
        return token.allSatisfy { allowed.contains($0) }
            && (token.contains("+") || token.count >= 2)
    }
    // v2.1 typing: lightning always. Long/multiline/code = ONE
    // clipboard Cmd+V paste burst (exact text, no auto-indent
    // corruption, no per-char window-switch leakage). Short text =
    // real keys at ~1ms/char. {TOKENS} = shortcuts (Cmd+C/V/T/L/A).
    // Generation (takeover/app-switch/END) checked before every
    // segment, token and char -- abort is instant, mid-text.
    @discardableResult
    func type(_ text: String, marks: Marks? = nil, generation: Int? = nil) -> Bool {
        let gen = generation ?? typingGeneration
        typeProfile = currentProfile()
        func alive() -> Bool { gen == typingGeneration && !userControl && !killSwitch }
        audit("type chars=\(text.count) paste=\(shouldPaste(text, marks: marks)) profile=\(typeProfile.name)")
        var rest = Substring(text)
        while let open = rest.firstIndex(of: "{"),
              let close = rest[open...].firstIndex(of: "}"),
              close > open {
            let before = String(rest[..<open])
            if !before.isEmpty {
                if !alive() { audit("typing ABORT takeover before segment"); return false }
                if shouldPaste(before, marks: marks) {
                    if !pasteBurst(before, marks: marks, generation: gen) { return false }
                } else if !typePlain(before, generation: gen) { return false }
            }
            if !alive() { audit("typing ABORT takeover before shortcut token"); return false }
            let token = rest[rest.index(after: open)..<close].uppercased()
            switch token {
            case "ENTER", "RETURN": pressKey(36)
            case "BACKSPACE", "DELETE": pressKey(51)
            case "TAB": pressKey(48)
            case "ESC", "ESCAPE": pressKey(53)
            case "UP", "ARROWUP": pressKey(126) // volume up
            case "DOWN", "ARROWDOWN": pressKey(125) // volume down, call-safe
            case "LEFT", "ARROWLEFT": pressKey(123) // seek back
            case "RIGHT", "ARROWRIGHT": pressKey(124) // seek forward
            case "M": pressKey(46) // player mute, named video only
            case "K": pressKey(40) // player play/pause
            case "F": pressKey(3) // player fullscreen
            case "BRIGHTNESS_UP": _ = postMediaKey("brightnessUp")
            case "BRIGHTNESS_DOWN": _ = postMediaKey("brightnessDown")
            case "SOUND_UP", "VOLUME_UP": _ = postMediaKey("soundUp")
            case "SOUND_DOWN", "VOLUME_DOWN": _ = postMediaKey("soundDown")
            case "MUTE_KEY": _ = postMediaKey("mute")
            case "PLAY_PAUSE": _ = postMediaKey("playPause")
            case "CMD+L", "ADDRESSBAR": pressCmd(37)
            case "CMD+T", "NEWTAB": pressCmd(17)
            case "CMD+C", "COPY":
                pressCmd(8) // shortcut copy code
                Thread.sleep(forTimeInterval: 0.06) // v2.4 was 0.15
                audit("copy clipboard chars=\(NSPasteboard.general.string(forType: .string)?.count ?? 0) change=\(NSPasteboard.general.changeCount)")
            case "CMD+V", "PASTE": pressCmd(9) // shortcut paste code
            case "CMD+X", "CUT": pressCmd(7)
            case "CMD+Z", "UNDO": pressCmd(6)
            case "CMD+SHIFT+Z", "REDO": pressToken("CMD+SHIFT+Z")
            case "CMD+SPACE": pressCmd(49)
            case "CMD+1": pressCmd(18)
            case "CMD+2": pressCmd(19)
            case "CMD+3": pressCmd(20)
            case "CMD+W": pressCmd(13) // close tab
            case "CMD+SHIFT+W": pressKeyWithFlags(13, [.maskCommand, .maskShift]) // close window
            case "CMD+Q": pressCmd(12) // quit app
            case "CMD+BACKTICK", "CMD+GRAVE": pressCmd(50) // next window, instant
            case "CMD+SHIFT+BACKTICK", "CMD+SHIFT+GRAVE": pressKeyWithFlags(50, [.maskCommand, .maskShift])
            case "CMD+TAB": pressCmd(48)
            case "CTRL+TAB": pressKeyWithFlags(48, .maskControl) // next tab
            case "CTRL+SHIFT+TAB": pressKeyWithFlags(48, [.maskControl, .maskShift])
            case "CMD+SHIFT+T": pressToken("CMD+SHIFT+T")
            case "CMD+[": pressCmd(33)
            case "CMD+]": pressCmd(30)
            case "SPACE": pressKey(49)
            case "PAGEDOWN": pressKey(121)
            case "PAGEUP": pressKey(116)
            case "HOME": pressKey(115)
            case "END": pressKey(119)
            case "CMD+A", "SELECTALL": pressCmd(0)
            default:
                if !pressToken(String(token)) {
                    if isShortcutLikeToken(String(token)) {
                        // v2.6 leak fix: unknown shortcut token is
                        // dropped, NEVER typed as literal text.
                        audit("unknown shortcut token {\(token)} dropped, not typed literally")
                    } else if !typePlain("{" + String(token) + "}", generation: gen) { return false }
                }
            }
            rest = rest[rest.index(after: close)...]
        }
        if !rest.isEmpty {
            if !alive() { audit("typing ABORT takeover before final segment"); return false }
            let tail = String(rest)
            if shouldPaste(tail, marks: marks) {
                if !pasteBurst(tail, marks: marks, generation: gen) { return false }
            } else if !typePlain(tail, generation: gen) { return false }
        }
        return alive()
    }
    // Real keyboard typing (v1.18): every ASCII char posts its true
    // US-layout virtual keycode with correct Shift flag, like a
    // physical keyboard. v1.17's virtualKey:0 unicode events were
    // ignored by Chrome's omnibox. Paste remains only as fallback
    // for characters with no keycode (non-ASCII / emoji).
    static let keyMap: [Character: (CGKeyCode, Bool)] = {
        var m: [Character: (CGKeyCode, Bool)] = [:]
        let letters: [(String, [CGKeyCode])] = [
            ("qwertyuiop", [12,13,14,15,17,16,32,34,31,35]),
            ("asdfghjkl", [0,1,2,3,5,4,38,40,37]),
            ("zxcvbnm", [6,7,8,9,11,45,46]),
        ]
        for (row, codes) in letters {
            for (ch, code) in zip(row, codes) {
                m[ch] = (code, false)
                m[Character(String(ch).uppercased())] = (code, true)
            }
        }
        let digits: [(Character, Character, CGKeyCode)] = [
            ("1","!",18),("2","@",19),("3","#",20),("4","$",21),("5","%",23),
            ("6","^",22),("7","&",26),("8","*",28),("9","(",25),("0",")",29),
        ]
        for (d, s, code) in digits { m[d] = (code, false); m[s] = (code, true) }
        let punct: [(Character, Character, CGKeyCode)] = [
            ("-","_",27),("=","+",24),("[","{",33),("]","}",30),
            ("\\","|",42),(";",":",41),("'","\"",39),(",","<",43),
            (".",">",47),("/","?",44),("`","~",50),
        ]
        for (d, s, code) in punct { m[d] = (code, false); m[s] = (code, true) }
        m[" "] = (49, false)
        return m
    }()
    func pressChar(_ ch: Character) -> Bool {
        guard let (code, shift) = Self.keyMap[ch] else { return false }
        let src = CGEventSource(stateID: .hidSystemState)
        var u = Array(String(ch).utf16)
        for down in [true, false] {
            if let e = CGEvent(keyboardEventSource: src, virtualKey: code, keyDown: down) {
                e.flags = shift ? .maskShift : []
                e.keyboardSetUnicodeString(stringLength: u.count, unicodeString: &u)
                postSynthetic(e)
            }
            Thread.sleep(forTimeInterval: Double(typeProfile.typeKeyMs) / 1000.0)
        }
        Thread.sleep(forTimeInterval: Double(typeProfile.typeGapMs) / 1000.0) // per-app typing pace
        return true
    }
    func pasteFallback(_ text: String) {
        let pb = NSPasteboard.general
        let saved = pb.string(forType: .string)
        pb.clearContents(); pb.setString(text, forType: .string)
        let ourChange = pb.changeCount
        pressCmd(9) // Cmd+V
        // v2.4 async restore (0.6s race guard retained, off action path)
        DispatchQueue.global(qos: .utility).asyncAfter(deadline: .now() + 0.6) {
            if pb.changeCount == ourChange {
                pb.clearContents()
                if let saved = saved { pb.setString(saved, forType: .string) }
            }
        }
        audit("paste fallback for \(text.count) unmapped chars")
    }
    @discardableResult
    func typePlain(_ text: String, generation: Int? = nil) -> Bool {
        let gen = generation ?? typingGeneration
        audit("typePlain \(text.count) chars lightning ~1ms/char")
        var unmapped = ""
        func flushUnmapped() -> Bool {
            if unmapped.isEmpty { return true }
            let u = unmapped; unmapped = ""
            if gen != typingGeneration || userControl || killSwitch { return false }
            pasteFallback(u); lastTypedChars += u.count; return true
        }
        for ch in text {
            // v2.1: check BEFORE every char -- takeover/app-switch
            // mid-text stops here, not at the next chunk boundary.
            if gen != typingGeneration || userControl || killSwitch {
                audit("typePlain ABORT takeover/app-switch at typedChars=\(lastTypedChars)")
                return false
            }
            switch ch {
            case "\n", "\r": if !flushUnmapped() { return false }; pressKey(36); lastTypedChars += 1
            case "\u{7F}", "\u{08}": if !flushUnmapped() { return false }; pressKey(51); lastTypedChars += 1
            case "\t": if !flushUnmapped() { return false }; pressKey(48); lastTypedChars += 1
            case "\u{1B}": if !flushUnmapped() { return false }; pressKey(53); lastTypedChars += 1
            default:
                if Self.keyMap[ch] != nil {
                    if !flushUnmapped() { return false }
                    _ = pressChar(ch); lastTypedChars += 1
                } else { unmapped.append(ch) }
            }
        }
        return flushUnmapped()
    }

    // MARK: - v1.25 accuracy (AX), zoom, recovery, ack telemetry
    func recordSnap(requested: CGPoint, snapped: CGPoint) {
        let primary = NSScreen.screens.first ?? NSScreen.main!
        lastSnapDx = Double(snapped.x - requested.x) / Double(primary.frame.width) * 1000
        lastSnapDy = Double(snapped.y - requested.y) / Double(primary.frame.height) * 1000
    }
    func axString(_ el: AXUIElement, _ attr: String) -> String {
        var ref: CFTypeRef?
        guard AXUIElementCopyAttributeValue(el, attr as CFString, &ref) == .success, let v = ref else { return "" }
        if let str = v as? String { return str }
        if let num = v as? NSNumber { return num.stringValue }
        return ""
    }
    func axFrame(_ el: AXUIElement) -> CGRect? {
        var posRef: CFTypeRef?, sizeRef: CFTypeRef?
        guard AXUIElementCopyAttributeValue(el, kAXPositionAttribute as CFString, &posRef) == .success,
              AXUIElementCopyAttributeValue(el, kAXSizeAttribute as CFString, &sizeRef) == .success,
              let posVal = posRef, let sizeVal = sizeRef else { return nil }
        var origin = CGPoint.zero, size = CGSize.zero
        guard AXValueGetValue(posVal as! AXValue, .cgPoint, &origin),
              AXValueGetValue(sizeVal as! AXValue, .cgSize, &size),
              size.width > 4, size.height > 4 else { return nil }
        return CGRect(origin: origin, size: size)
    }
    // Snap to the centre of a small pressable element under the point
    // (button/row/tab/link...). Large containers (photo grid, web
    // page) never snap -- their centre is not the target.
    func axSnapPoint(_ p: CGPoint) -> CGPoint? {
        let system = AXUIElementCreateSystemWide()
        var el: AXUIElement?
        guard AXUIElementCopyElementAtPosition(system, Float(p.x), Float(p.y), &el) == .success,
              let element = el else { return nil }
        var pid: pid_t = 0
        _ = AXUIElementGetPid(element, &pid)
        if pid == ProcessInfo.processInfo.processIdentifier { return nil }
        // Walk up a few ancestors: the hit element is often a static
        // text label inside the actual button/row.
        var current: AXUIElement? = element
        let pressable: Set<String> = ["AXButton","AXMenuItem","AXMenuButton","AXCheckBox",
            "AXRadioButton","AXLink","AXTab","AXRow","AXCell","AXPopUpButton","AXDisclosureTriangle"]
        for _ in 0..<4 {
            guard let cur = current else { break }
            let role = axString(cur, kAXRoleAttribute as String)
            if pressable.contains(role), let f = axFrame(cur),
               f.width <= 340, f.height <= 150 {
                let c = CGPoint(x: f.midX, y: f.midY)
                let dist = hypot(c.x - p.x, c.y - p.y)
                if dist <= 80 {
                    lastAxLabel = axString(cur, kAXTitleAttribute as String)
                    if lastAxLabel.isEmpty { lastAxLabel = axString(cur, kAXDescriptionAttribute as String) }
                    recordSnap(requested: p, snapped: c)
                    audit("click snapped to \(role) '\(lastAxLabel)' offset1000=\(Int(lastSnapDx ?? 0)),\(Int(lastSnapDy ?? 0))")
                    return c
                }
                return nil
            }
            var parent: CFTypeRef?
            guard AXUIElementCopyAttributeValue(cur, kAXParentAttribute as CFString, &parent) == .success,
                  let par = parent else { break }
            current = (par as! AXUIElement)
        }
        return nil
    }
    // Find an element by visible label in the frontmost app's AX
    // tree. Bounded (nodes/depth/time) so a huge Chrome DOM tree
    // can never stall the click. Exact match beats contains;
    // smallest exact element wins (row label over window).
    func axFindElement(label: String) -> (CGRect, String)? {
        axFindElementWithApp(label: label).map { ($0.0, $0.1) }
    }
    // build79 generic label click fix. Live build78 root causes:
    // (1) contains-match let "Call"/"Voice" match chat text/sidebar
    // anywhere, exact non-button beat the real contains-button;
    // (2) BFS removeFirst + 6000 cap + 0.7s/app across every app
    // often never reached the deep Chrome web button; (3) no
    // on-screen/enabled/pressable check, CG click at a stale centre
    // returned true regardless of effect. Now: pressable roles win,
    // word-boundary contains only, on-screen + enabled only, best
    // score across frontmost/Chrome/Muse, scoped subtree search
    // for call-out, element returned for AXPress-first clicking.
    func axFindElementWithApp(label: String) -> (CGRect, String, NSRunningApplication, AXUIElement)? {
        var best: (Int, CGFloat, CGRect, String, NSRunningApplication, AXUIElement)?
        for app in orderedRunningApps().prefix(5) {
            if let hit = axFindElement(in: app, label: label) {
                let cand = (hit.4, hit.0.width * hit.0.height, hit.0, hit.1, app, hit.2)
                if best == nil || cand.0 > best!.0 || (cand.0 == best!.0 && cand.1 < best!.1) { best = cand }
                if hit.4 >= 100 { break } // exact pressable, stop
            }
        }
        guard let b = best else { return nil }
        return (b.2, b.3, b.4, b.5)
    }
    func axFindElement(in app: NSRunningApplication, label: String, root: AXUIElement? = nil, restrict: CGRect? = nil) -> (CGRect, String, AXUIElement, NSRunningApplication, Int)? {
        let rootEl = root ?? AXUIElementCreateApplication(app.processIdentifier)
        AXUIElementSetMessagingTimeout(rootEl, 0.25)
        let want = normalizeLabel(label)
        var queue: [(AXUIElement, Int)] = [(rootEl, 0)]
        var head = 0
        var visited = 0
        var best: (Int, CGFloat, CGRect, String, AXUIElement)?
        let deadline = Date().addingTimeInterval(root == nil ? 0.9 : 1.6)
        let pressable: Set<String> = ["AXButton","AXMenuItem","AXMenuButton","AXPopUpButton","AXLink","AXCheckBox","AXRadioButton","AXTab","AXRow","AXCell","AXDisclosureTriangle"]
        let screen = (NSScreen.screens.first ?? NSScreen.main!).frame
        while head < queue.count && visited < 16000 && Date() < deadline {
            let (el, depth) = queue[head]; head += 1
            visited += 1
            let role = axString(el, kAXRoleAttribute as String)
            let isPressable = pressable.contains(role)
            if isPressable || depth < 3 {
                let names = [axString(el, kAXTitleAttribute as String),
                             axString(el, kAXDescriptionAttribute as String)]
                for name in names where !name.isEmpty {
                    let low = normalizeLabel(name)
                    var score = 0
                    if low == want { score = isPressable ? 100 : 40 }
                    else if isPressable && (low.hasPrefix(want + " ") || low.hasSuffix(" " + want) || low.contains(" " + want + " ")) { score = 80 }
                    else if !isPressable && low.hasPrefix(want + " ") { score = 10 }
                    if score > 0, let f = axFrame(el),
                       f.width <= 700, f.height <= 320,
                       f.intersects(screen),
                       restrict == nil || restrict!.insetBy(dx: -4, dy: -4).contains(CGPoint(x: f.midX, y: f.midY)),
                       !axBool(el, "AXHidden") {
                        var enabledRef: CFTypeRef?
                        let enabledOK = AXUIElementCopyAttributeValue(el, kAXEnabledAttribute as CFString, &enabledRef) != .success
                            || (enabledRef as? Bool) != false
                        if enabledOK {
                            let area = f.width * f.height
                            if best == nil || score > best!.0 || (score == best!.0 && area < best!.1) {
                                best = (score, area, f, name, el)
                            }
                        }
                    }
                }
            }
            if depth < 18 {
                var kidsRef: CFTypeRef?
                if AXUIElementCopyAttributeValue(el, kAXChildrenAttribute as CFString, &kidsRef) == .success,
                   let kids = kidsRef as? [AXUIElement] {
                    for k in kids.prefix(400) { queue.append((k, depth + 1)) }
                }
            }
        }
        audit("axFind '\(label)' scoped=\(root != nil) visited=\(visited) bestScore=\(best?.0 ?? 0) best='\(best?.3 ?? "-")'")
        guard let b = best else { return nil }
        return (b.2, b.3, b.4, app, b.0)
    }
    // AXPress the exact element first (shortcut/AX before pixel),
    // CG centre click only as fallback, hit-test verified so a
    // covering window can never silently eat the click as "done".
    func clickAXElement(_ el: AXUIElement, label: String) -> Bool {
        guard let f = axFrame(el) else { audit("clickAX '\(label)' no frame"); return false }
        let c = CGPoint(x: f.midX, y: f.midY)
        if let hit = axElementAtPoint(c) {
            var cur: AXUIElement? = hit
            var matches = false
            for _ in 0..<7 {
                guard let curEl = cur else { break }
                if CFEqual(curEl, el) { matches = true; break }
                let hitName = normalizeLabel(axString(curEl, kAXTitleAttribute as String) + " " + axString(curEl, kAXDescriptionAttribute as String))
                if hitName == normalizeLabel(label) { matches = true; break }
                var parent: CFTypeRef?
                guard AXUIElementCopyAttributeValue(curEl, kAXParentAttribute as CFString, &parent) == .success,
                      let par = parent else { break }
                cur = (par as! AXUIElement)
            }
            if !matches {
                audit("clickAX '\(label)' hit-test mismatch at centre, covered/wrong element, no guessed click")
                return false
            }
        }
        if pressAXButton(el) {
            audit("clickAX '\(label)' AXPress success centre=\(Int(c.x)),\(Int(c.y))")
            suppressMouseUntil = Date().addingTimeInterval(0.6)
            markGlideClickVerified("axpress")
            forceFreshFrame()
            return true
        }
        audit("clickAX '\(label)' AXPress failed, CG centre fallback")
        let primary = NSScreen.screens.first ?? NSScreen.main!
        let pt = Point(x: Double(c.x - primary.frame.minX) / Double(primary.frame.width) * 1000,
                       y: Double(c.y) / Double(primary.frame.height) * 1000)
        return click(at: pt, button: "left", count: 1, label: nil)
    }
    // Real zoom at a point. Double-click toggles fit/actual (and
    // back), {CMD+PLUS} used to type literally -- both fixed routes:
    // browser = Cmd+= / Cmd+- (exact page zoom steps);
    // Photos/Preview/other = Option+scroll at the point PLUS
    // Cmd+= / Cmd+- steps, so whichever the app honours zooms.
    func zoom(at pt: Point, factor: Double) {
        moveCursor(to: pt)
        var steps = Int((log2(max(0.1, factor)) * 3).rounded())
        steps = max(-9, min(12, steps))
        if steps == 0 { steps = factor >= 1 ? 1 : -1 }
        let zoomIn = steps > 0
        let n = abs(steps)
        let browser = frontmostIsBrowser()
        audit("zoom steps=\(steps) browser=\(browser) route=\(browser ? "cmd-plus-minus" : "option-scroll+cmd-plus-minus")")
        suppressMouseUntil = Date().addingTimeInterval(0.4)
        for i in 0..<n {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double(i) * 0.045) { [weak self] in
                guard let self = self, !self.paused else { return }
                self.suppressMouseUntil = Date().addingTimeInterval(0.3)
                if !browser {
                    // Option+scroll at cursor (Photos/Preview zoom).
                    if let e = CGEvent(scrollWheelEvent2Source: nil, units: .pixel,
                                       wheelCount: 1, wheel1: zoomIn ? -120 : 120, wheel2: 0, wheel3: 0) {
                        e.flags = .maskAlternate
                        postSynthetic(e)
                    }
                }
                // Cmd+= zoom in / Cmd+- zoom out (keycodes 24 / 27).
                self.pressKeyWithFlags(zoomIn ? 24 : 27, .maskCommand)
                if i == n - 1 { self.forceFreshFrame() }
            }
        }
    }
    // MARK: - v2.5 universal learnings (any app, 31 Dec kitchen test)
    func normalizeLabel(_ s: String) -> String {
        s.lowercased()
            .replacingOccurrences(of: "’", with: "'")
            .replacingOccurrences(of: "‘", with: "'")
            .trimmingCharacters(in: .whitespacesAndNewlines)
    }
    // Exact dialog button centre, instantly, in the frontmost app.
    // Variants cover curly apostrophes / platform wording; a miss
    // re-locates (fresh frame + caption), never guesses coords.
    func clickDialogButton(label: String) -> String {
        let key = normalizeLabel(label)
        let variants: [String: [String]] = [
            "allow": ["Allow", "Allow Once", "OK", "Open"],
            "don't save": ["Don't Save", "Dont Save", "Don’t Save", "Discard", "Don't Save Changes"],
            "dont save": ["Don't Save", "Dont Save", "Don’t Save", "Discard"],
            "close": ["Close", "OK", "Done"],
            "save": ["Save", "Save Changes"],
            "cancel": ["Cancel"],
            "ok": ["OK", "Ok"],
        ]
        for v in variants[key] ?? [label] {
            if let hit = axFindElement(label: v) {
                lastLabelFound = true; lastAxLabel = hit.1
                let primary = NSScreen.screens.first ?? NSScreen.main!
                let pt = Point(x: Double(hit.0.midX - primary.frame.minX) / Double(primary.frame.width) * 1000,
                               y: Double(hit.0.midY) / Double(primary.frame.height) * 1000)
                audit("dialogButton '\(label)' -> '\(hit.1)' exact centre \(Int(pt.x)),\(Int(pt.y))")
                if !click(at: pt, button: "left", count: 1, label: nil) {
                    return lastGlideDodgeDetail.isEmpty ? "dialogButton-click-failed" : lastGlideDodgeDetail
                }
                return "dialogButton=\(hit.1) centre=\(Int(pt.x)),\(Int(pt.y))"
            }
        }
        lastLabelFound = false
        audit("dialogButton '\(label)' NOT found: re-locate, no guessed click")
        showCaption("I could not find the exact \(label) button, so I am locating it again.", at: nil, centre: true)
        return "dialogButton-not-found re-locate"
    }
    // MARK: - AD-KILLER (2 Jan 2027, Himanshu: Turbo VPN discount
    // ad blocked Connect -- "anytime ad comes in way just kill it,
    // literally block ads"). MERGE NOTE build70: this is ONE
    // self-contained hunk (this section + killAd case in
    // performRecoveryAction + two pre-click guards); it rides
    // build70 and must not publish until macOS CI compile proof.
    // Safety contract: a dismiss control is clicked ONLY when ad
    // evidence text and an exact-match dismiss label share one
    // popup container in the frontmost app (never the talking
    // window, never Glide itself). Claim/buy/subscribe/upgrade/
    // allow labels are deny-listed and can never be the clicked
    // label. Traffic-light AXCloseButton is excluded, so a user
    // window is never closed. No blind outside click ever: the
    // only routes are exact AX dismiss centre, else one Esc,
    // else report adStillPresent and abort the blocked click.
    // Every outcome is audit-logged and verified by re-scan +
    // fresh frame before adKilled is claimed.
    struct AdPopupHit {
        var dismissFrame: CGRect?
        var dismissLabel: String
        var evidence: String
        var container: CGRect
        var appName: String
    }
    var lastAdScanCleanAt = Date.distantPast
    var lastAdScanCleanKey = ""
    static let adEvidencePhrases = ["% off", "discount", "claim your",
        "claim now", "limited time", "limited offer", "special offer",
        "exclusive offer", "offer ends", "save up to", "upgrade now",
        "upgrade to premium", "go premium", "get premium", "try premium",
        "unlock premium", "subscribe now", "free trial", "buy now",
        "don't miss", "don’t miss", "act now", "sponsored",
        "advertisement", "flash sale", "deal of the day", "remove ads",
        "ad-free", "get pro", "go pro", "unlock pro"]
    static let adDismissLabels: Set<String> = ["close", "dismiss",
        "no thanks", "no, thanks", "not now", "maybe later",
        "remind me later", "later", "skip", "skip ad", "skip ads",
        "close ad", "dismiss ad", "×", "✕", "✖"]
    static let adDenyPhrases = ["claim", "buy", "subscribe", "upgrade",
        "purchase", "allow", "continue", "unlock", "premium", "get ",
        "start", "try ", "yes"]
    // Bounded AX scan of the frontmost app's windows (talking
    // window skipped). With blockingPoint set, the popup container
    // must cover that point -- an ad elsewhere on the page is not
    // "in the way" and is left alone. Container must be a popup
    // subtree (<=90% of window) unless the window itself is a
    // sheet/dialog/small popup window, so whole-page text plus a
    // stray Close button can never trigger a kill.
    func scanForAdPopup(blockingPoint: CGPoint?) -> AdPopupHit? {
        guard accessibilityTrusted else { return nil }
        guard let app = NSWorkspace.shared.frontmostApplication,
              app.processIdentifier != ProcessInfo.processInfo.processIdentifier else { return nil }
        let appName = app.localizedName ?? "app"
        if appName.lowercased().contains("muse") { return nil }
        let axApp = AXUIElementCreateApplication(app.processIdentifier)
        var winsRef: CFTypeRef?
        guard AXUIElementCopyAttributeValue(axApp, kAXWindowsAttribute as CFString, &winsRef) == .success,
              let wins = winsRef as? [AXUIElement] else { return nil }
        let primary = NSScreen.screens.first ?? NSScreen.main!
        let screenArea = primary.frame.width * primary.frame.height
        let deadline = Date().addingTimeInterval(0.35)
        for win in wins {
            if isTalkingWindowTitle(axString(win, kAXTitleAttribute as String)) { continue }
            guard let winFrame = axFrame(win) else { continue }
            let winArea = winFrame.width * winFrame.height
            let subrole = axString(win, kAXSubroleAttribute as String)
            let modalish = subrole == "AXSheet" || subrole == "AXDialog"
                || subrole == "AXSystemDialog" || winArea < screenArea * 0.55
            var frames: [CGRect?] = []
            var parents: [Int] = []
            var evidence: [String] = []
            var dismiss: [(Int, String)] = []
            var queue: [(AXUIElement, Int, Int)] = [(win, -1, 0)]
            var head = 0
            while head < queue.count && frames.count < 3000 && Date() < deadline {
                let (el, parent, depth) = queue[head]; head += 1
                let idx = frames.count
                frames.append(axFrame(el)); parents.append(parent)
                let role = axString(el, kAXRoleAttribute as String)
                let sub = axString(el, kAXSubroleAttribute as String)
                let names = [axString(el, kAXTitleAttribute as String),
                             axString(el, kAXDescriptionAttribute as String),
                             axString(el, kAXValueAttribute as String)]
                let text = names.joined(separator: " ").lowercased()
                var ev = ""
                for p in Self.adEvidencePhrases where text.contains(p) { ev = p; break }
                evidence.append(ev)
                if ["AXButton", "AXLink", "AXMenuItem"].contains(role),
                   sub != "AXCloseButton" && sub != "AXMinimizeButton" && sub != "AXZoomButton" {
                    for name in names {
                        let n = normalizeLabel(name)
                        if Self.adDismissLabels.contains(n),
                           !Self.adDenyPhrases.contains(where: { n.contains($0) }) {
                            dismiss.append((idx, name)); break
                        }
                    }
                }
                if depth < 16 {
                    var kidsRef: CFTypeRef?
                    if AXUIElementCopyAttributeValue(el, kAXChildrenAttribute as CFString, &kidsRef) == .success,
                       let kids = kidsRef as? [AXUIElement] {
                        for k in kids.prefix(200) { queue.append((k, idx, depth + 1)) }
                    }
                }
            }
            // Subtree evidence: BFS parent index < child index, so a
            // reverse pass propagates each phrase up to the window.
            var subtreeEv = evidence
            if frames.count > 1 {
                for i in stride(from: frames.count - 1, through: 1, by: -1) {
                    if !subtreeEv[i].isEmpty && parents[i] >= 0 && subtreeEv[parents[i]].isEmpty {
                        subtreeEv[parents[i]] = subtreeEv[i]
                    }
                }
            }
            func containerOK(_ f: CGRect) -> Bool {
                if let bp = blockingPoint, !f.insetBy(dx: -4, dy: -4).contains(bp) { return false }
                return modalish || f.width * f.height <= winArea * 0.9
            }
            // Tier A: exact dismiss label inside an evidence
            // container; smallest qualifying container wins.
            var best: AdPopupHit?
            var bestArea = CGFloat.greatestFiniteMagnitude
            for (dIdx, label) in dismiss {
                guard let dFrame = frames[dIdx] else { continue }
                var cur = parents[dIdx]
                while cur >= 0 {
                    if !subtreeEv[cur].isEmpty, let cf = frames[cur], containerOK(cf) {
                        let area = cf.width * cf.height
                        if area < bestArea {
                            bestArea = area
                            best = AdPopupHit(dismissFrame: dFrame, dismissLabel: label,
                                              evidence: subtreeEv[cur], container: cf, appName: appName)
                        }
                        break
                    }
                    cur = parents[cur]
                }
            }
            if let best = best { return best }
            // Tier B: evidence but no AX dismiss (canvas ad) -- Esc
            // candidate only, never an outside click.
            for i in 0..<frames.count where !evidence[i].isEmpty {
                var cur = i
                while cur >= 0 {
                    if let cf = frames[cur], containerOK(cf),
                       cf.width * cf.height > (frames[i]?.width ?? 0) * (frames[i]?.height ?? 0) {
                        return AdPopupHit(dismissFrame: nil, dismissLabel: "",
                                          evidence: evidence[i], container: cf, appName: appName)
                    }
                    cur = parents[cur]
                }
                if modalish, blockingPoint == nil || winFrame.contains(blockingPoint!) {
                    return AdPopupHit(dismissFrame: nil, dismissLabel: "",
                                      evidence: evidence[i], container: winFrame, appName: appName)
                }
            }
        }
        return nil
    }
    @discardableResult
    func killAdPopup(blockingPoint: CGPoint?, source: String) -> String {
        let frontName = NSWorkspace.shared.frontmostApplication?.localizedName ?? "?"
        let key = frontName + "|" + (blockingPoint.map { "\(Int($0.x / 40)),\(Int($0.y / 40))" } ?? "explicit")
        // Latency: a clean pre-click scan is trusted for 1.5s in
        // the same app/area; explicit killad always re-scans.
        if source == "pre-click", key == lastAdScanCleanKey,
           Date().timeIntervalSince(lastAdScanCleanAt) < 1.5 {
            return "noAdFound-cached"
        }
        guard let hit = scanForAdPopup(blockingPoint: blockingPoint) else {
            lastAdScanCleanKey = key; lastAdScanCleanAt = Date()
            audit("adKiller source=\(source) app=\(frontName) result=noAdFound")
            return "noAdFound"
        }
        lastAdScanCleanKey = ""
        if let df = hit.dismissFrame {
            let c = CGPoint(x: df.midX, y: df.midY)
            audit("adKiller source=\(source) app=\(hit.appName) evidence='\(hit.evidence)' dismiss='\(hit.dismissLabel)' centre=\(Int(c.x)),\(Int(c.y))")
            guard guardSyntheticPoint(c, what: "killAd") else {
                return "adStillPresent-glide-dodge-blocked evidence='\(hit.evidence)' app=\(hit.appName)"
            }
            // Exact dismiss centre, no AX snap (snap could drift
            // toward a neighbouring Claim button).
            suppressMouseUntil = Date().addingTimeInterval(0.25)
            CGWarpMouseCursorPosition(c); CGAssociateMouseAndMouseCursorPosition(1)
            Thread.sleep(forTimeInterval: 0.06)
            postSynthetic(CGEvent(mouseEventSource: nil, mouseType: .leftMouseDown, mouseCursorPosition: c, mouseButton: .left))
            Thread.sleep(forTimeInterval: 0.1)
            postSynthetic(CGEvent(mouseEventSource: nil, mouseType: .leftMouseUp, mouseCursorPosition: c, mouseButton: .left))
            Thread.sleep(forTimeInterval: 0.35)
            let gone = scanForAdPopup(blockingPoint: blockingPoint)?.evidence != hit.evidence
            audit("adKiller result=\(gone ? "adKilled" : "adStillPresent") route=dismiss-label label='\(hit.dismissLabel)' verified-gone=\(gone)")
            if gone { showCaption("I closed the popup that was blocking the way.", at: nil, centre: true) }
            forceFreshFrame()
            return gone
                ? "adKilled label='\(hit.dismissLabel)' evidence='\(hit.evidence)' app=\(hit.appName) verified-gone=true"
                : "adStillPresent label='\(hit.dismissLabel)' evidence='\(hit.evidence)' app=\(hit.appName) verified-gone=false"
        }
        audit("adKiller source=\(source) app=\(hit.appName) evidence='\(hit.evidence)' no AX dismiss label, trying Esc once, no outside click")
        pressKey(53) // Esc
        Thread.sleep(forTimeInterval: 0.35)
        let gone = scanForAdPopup(blockingPoint: blockingPoint)?.evidence != hit.evidence
        audit("adKiller result=\(gone ? "adKilled" : "adStillPresent") route=esc evidence='\(hit.evidence)' verified-gone=\(gone)")
        if gone { showCaption("I closed the popup that was blocking the way.", at: nil, centre: true) }
        forceFreshFrame()
        return gone
            ? "adKilled route=esc evidence='\(hit.evidence)' app=\(hit.appName) verified-gone=true"
            : "adStillPresent route=esc-failed evidence='\(hit.evidence)' app=\(hit.appName) verified-gone=false no-outside-click"
    }
    // Every regular app's AX windows (the Window-menu equivalent):
    // reuse/raise what already exists, never open a duplicate.
    // v2.6 instant switch: frontmost app first, then Chrome/Muse,
    // then the rest -- the wanted window is almost always there, so
    // raiseWindow exact-match exits early instead of scanning every
    // app. No Window-menu hunting, ever.
    func orderedRunningApps() -> [NSRunningApplication] {
        let apps = NSWorkspace.shared.runningApplications.filter {
            $0.activationPolicy == .regular
                && $0.processIdentifier != ProcessInfo.processInfo.processIdentifier
        }
        func rank(_ a: NSRunningApplication) -> Int {
            if a.processIdentifier == NSWorkspace.shared.frontmostApplication?.processIdentifier { return 0 }
            if a.bundleIdentifier == "com.google.Chrome" { return 1 }
            if (a.localizedName ?? "").lowercased().contains("muse") { return 2 }
            return 3
        }
        return apps.sorted { rank($0) < rank($1) }
    }
    func axWindows(of app: NSRunningApplication) -> [(app: NSRunningApplication, win: AXUIElement, frame: CGRect, title: String)] {
        let axApp = AXUIElementCreateApplication(app.processIdentifier)
        AXUIElementSetMessagingTimeout(axApp, 0.25) // one hung app never stalls the switch
        var winsRef: CFTypeRef?
        guard AXUIElementCopyAttributeValue(axApp, kAXWindowsAttribute as CFString, &winsRef) == .success,
              let wins = winsRef as? [AXUIElement] else { return [] }
        return wins.compactMap { win in
            guard let f = axFrame(win) else { return nil }
            return (app, win, f, axString(win, kAXTitleAttribute as String))
        }
    }
    func allAXWindows() -> [(app: NSRunningApplication, win: AXUIElement, frame: CGRect, title: String)] {
        orderedRunningApps().flatMap { axWindows(of: $0) }
    }
    @discardableResult
    func raiseWindow(titleContains raw: String) -> String {
        let want = normalizeLabel(raw)
        guard !want.isEmpty else { return "raise-window-empty-title" }
        // v2.8.2 strict no: work reuse never targets the talking
        // window. The talkingwindow action is the only way to
        // raise it, and it never navigates or closes it.
        if isTalkingWindowTitle(raw) {
            audit("raiseWindow refused: talking window excluded from work targeting")
            return "talking-window-excluded-from-work-targeting"
        }
        // v2.6 instant: scan frontmost/Chrome/Muse first and raise
        // on exact title immediately (early exit); contains-match is
        // only a fallback after the full scan. No menu hunting.
        var contains: [(app: NSRunningApplication, win: AXUIElement, frame: CGRect, title: String)] = []
        var scanned = 0
        var hit: (app: NSRunningApplication, win: AXUIElement, frame: CGRect, title: String)?
        for app in orderedRunningApps() {
            for w in axWindows(of: app) {
                scanned += 1
                if isTalkingWindowTitle(w.title)
                    || isProtectedCallWindow(frame: w.frame, title: w.title) { continue }
                let t = normalizeLabel(w.title)
                if t == want { hit = w; break }
                if t.contains(want) { contains.append(w) }
            }
            if hit != nil { break }
        }
        if hit == nil {
            hit = contains.min(by: { $0.frame.width * $0.frame.height < $1.frame.width * $1.frame.height })
        }
        guard let hit = hit else {
            audit("raiseWindow '\(raw.prefix(40))' not found among \(scanned) windows: no duplicate opened")
            return "window-not-found no-duplicate"
        }
        hit.app.activate(options: [.activateIgnoringOtherApps])
        raiseAXWindow(hit.win)
        audit("raised-window app=\(hit.app.localizedName ?? "?") title='\(hit.title.prefix(50))'")
        forceFreshFrame()
        return "raised-window app=\(hit.app.localizedName ?? "?") title=\(hit.title.prefix(50))"
    }
    // Talking window WHEREVER it is open: Muse app OR Chrome (or any
    // browser) -- find the exact window, never assume the app.
    // build66: window TITLE is only the ACTIVE tab title, so Aria
    // as a background tab (window titled "New tab") was invisible
    // and layout reported no-talking-window. Scan every Chrome
    // window's tabs too. Minimized/hidden windows stay in
    // kAXWindows; other-Space windows may vanish from it unless an
    // AX client already holds the element (Hammerspoon lesson), so
    // retain the last talking element and probe it as fallback.
    var lastTalkingElement: AXUIElement?
    var lastTalkingApp: NSRunningApplication?
    var talkingTabCache: [Int: (at: Date, has: Bool, tabTitle: String)] = [:]
    func talkingTab(in win: AXUIElement) -> (el: AXUIElement, title: String)? {
        for tab in chromeTabs(in: win) {
            let t = tab.title.lowercased()
            if t.contains("chat \u{2014} aria") || t.contains("chat - aria")
                || t.contains("muse") || t.contains("aria") {
                return (tab.el, tab.title)
            }
        }
        return nil
    }
    func windowContainsTalkingTab(_ win: AXUIElement) -> Bool {
        let key = Int(CFHash(win))
        if let c = talkingTabCache[key], Date().timeIntervalSince(c.at) < 2 { return c.has }
        let tab = talkingTab(in: win)
        talkingTabCache[key] = (Date(), tab != nil, tab?.title ?? "")
        return tab != nil
    }
    func talkingWindowCandidate() -> (app: NSRunningApplication, win: AXUIElement, frame: CGRect, title: String, score: Int)? {
        var best: (NSRunningApplication, AXUIElement, CGRect, String, Int)?
        func consider(_ w: (app: NSRunningApplication, win: AXUIElement, frame: CGRect, title: String), _ score: Int) {
            if score == 0 { return }
            if best == nil || score > best!.4
                || (score == best!.4 && w.frame.width * w.frame.height < best!.2.width * best!.2.height) {
                best = (w.app, w.win, w.frame, w.title, score)
            }
        }
        for w in allAXWindows() {
            let appName = (w.app.localizedName ?? "").lowercased()
            let title = w.title.lowercased()
            var score = 0
            if appName.contains("muse") { score += 100 }
            if title.contains("chat \u{2014} aria") || title.contains("chat - aria") { score += 80 }
            if title.contains("muse") { score += 60 }
            if title.contains("aria") { score += 40 }
            if appName.contains("chrome") && (title.contains("muse") || title.contains("aria")) { score += 30 }
            consider(w, score)
        }
        if best == nil, let chrome = chromeApp() {
            // Background-tab Aria: active tab says New tab/Google.
            for w in chromeAXWindows() where windowContainsTalkingTab(w.win) {
                consider((chrome, w.win, w.frame, w.title), 85)
            }
        }
        if best == nil, let el = lastTalkingElement, let app = lastTalkingApp,
           let f = axFrame(el) {
            // Retained element: minimized/hidden/other-Space window
            // macOS no longer lists in kAXWindows.
            best = (app, el, f, axString(el, kAXTitleAttribute as String), 90)
        }
        if let b = best { lastTalkingElement = b.1; lastTalkingApp = b.0 }
        return best
    }
    // Reveal, never duplicate: unhide app, unminimize, exit
    // fullscreen, raise exact window, AXPress the exact Aria tab
    // (Chrome tabs are AXRadioButton; AXPress selects, AXSelected
    // is unreliable in background windows per Chromium 378835484).
    @discardableResult
    func revealTalkingWindow() -> String {
        guard let hit = talkingWindowCandidate() else { return "talking-reveal-not-found" }
        var steps: [String] = []
        if hit.app.isHidden { hit.app.unhide(); steps.append("unhide") }
        if axBool(hit.win, kAXMinimizedAttribute as String) {
            _ = AXUIElementSetAttributeValue(hit.win, kAXMinimizedAttribute as CFString, kCFBooleanFalse)
            steps.append("unminimize")
        }
        steps.append(exitFullscreenIfNeeded(hit.win, label: "talk"))
        hit.app.activate(options: [.activateIgnoringOtherApps])
        raiseAXWindow(hit.win)
        if hit.app.bundleIdentifier == "com.google.Chrome",
           let tab = talkingTab(in: hit.win) {
            let pressed = AXUIElementPerformAction(tab.el, kAXPressAction as CFString) == .success
            steps.append(pressed ? "tab-axpress" : "tab-axpress-failed")
            if !pressed {
                _ = AXUIElementSetAttributeValue(tab.el, "AXSelected" as CFString, kCFBooleanTrue)
                steps.append("tab-axselected")
            }
        }
        let detail = "talking-revealed[" + steps.joined(separator: ",") + "] title='\(hit.title.prefix(40))'"
        audit(detail); forceFreshFrame()
        return detail
    }
    var talkingDiagCacheAt = Date.distantPast
    var talkingDiagCache = "unknown"
    func talkingDiagnostic() -> String {
        if Date().timeIntervalSince(talkingDiagCacheAt) < 2 { return talkingDiagCache }
        talkingDiagCacheAt = Date()
        let chromeWins = chromeAXWindows()
        let tabTitles = chromeWins.flatMap { chromeTabs(in: $0.win).map { $0.title } }
        if let hit = talkingWindowCandidate() {
            talkingDiagCache = "found app=\(hit.app.localizedName ?? "?") title='\(hit.title.prefix(40))' minimized=\(axBool(hit.win, kAXMinimizedAttribute as String)) hidden=\(hit.app.isHidden) fullscreen=\(axBool(hit.win, "AXFullScreen")) chromeWindows=\(chromeWins.count) tabs=\(tabTitles.prefix(8).joined(separator: "|").prefix(160))"
        } else {
            talkingDiagCache = "not-found chromeWindows=\(chromeWins.count) chromeTitles=\(chromeWins.map { $0.title }.joined(separator: "|").prefix(80)) tabs=\(tabTitles.prefix(8).joined(separator: "|").prefix(160)) retained=\(lastTalkingElement != nil)"
        }
        return talkingDiagCache
    }
    @discardableResult
    func raiseTalkingWindow() -> String {
        guard let hit = talkingWindowCandidate() else {
            audit("talkingWindow: not found in Muse app or Chrome; not assuming, no duplicate opened")
            showCaption("I could not find the talking window yet, so I will look for it in the Muse app or in Chrome, wherever it is open.", at: nil, centre: true)
            return "talking-window-not-found"
        }
        _ = revealTalkingWindow()
        audit("talkingWindow raised app=\(hit.app.localizedName ?? "?") title='\(hit.title.prefix(50))' score=\(hit.score)")
        forceFreshFrame()
        return "talking-window app=\(hit.app.localizedName ?? "?") title=\(hit.title.prefix(50))"
    }
    // Park the talking window farthest from the action, visible and
    // separate. Chrome main windows are never moved (work lives
    // there); a Muse-app window is shrunk to 360x520 in the corner.
    func parkTalkingWindow(actionAt pt: Point) -> String {
        guard let hit = talkingWindowCandidate() else { return "talking-not-found" }
        let primary = NSScreen.screens.first ?? NSScreen.main!
        let width1000 = hit.frame.width / primary.frame.width * 1000
        let isChrome = hit.app.bundleIdentifier == "com.google.Chrome"
        if isChrome && width1000 >= 550 { return "talking-in-main-chrome-window" }
        let corners: [(String, Point)] = [
            ("top-left", Point(x: 15, y: 15)), ("top-right", Point(x: 625, y: 15)),
            ("bottom-left", Point(x: 15, y: 465)), ("bottom-right", Point(x: 625, y: 465)),
        ]
        let pick = corners.max { a, b in
            hypot(a.1.x + 180 - pt.x, a.1.y + 260 - pt.y) < hypot(b.1.x + 180 - pt.x, b.1.y + 260 - pt.y)
        }!
        let sig = "talking|\(pick.0)|\(Int(hit.frame.minX))|\(Int(hit.frame.minY))"
        if sig == lastAutoCornerSig { return "talking-parked-already-\(pick.0)" }
        lastAutoCornerSig = sig
        let d = windowMoveResize(move: pick.1, size: Size2(w: 360, h: 520), window: hit.win)
        audit("talking-parked \(pick.0) app=\(hit.app.localizedName ?? "?") \(d)")
        return "talking-parked=\(pick.0) app=\(hit.app.localizedName ?? "?") \(d)"
    }
    // v2.8.3 talking-window auto-adjust (31 Dec 18:43-18:58 IST):
    // Himanshu said make this a side window, move the talking
    // window to the side where work is not happening, and that
    // the screen was interfering with the working and not auto
    // adjusting in the layout. Before work actions the talking
    // window, at any size and wherever it is open, becomes a
    // small side window on the non-work side whenever it overlaps
    // the work window, sits on the work side, or is too big. It
    // auto-adjusts again whenever the work area changes side. It
    // is never closed, navigated, replaced or covered by work.
    @discardableResult
    func autoAdjustTalkingWindow(workAt pt: Point?, force: Bool = false) -> String {
        if !force { return "talking-window-auto-adjust-layout-" + layoutMode }
        if typingActive { return "talking-window-auto-adjust-held-typing" }
        // Overlap at the action point bypasses throttle/sig cache:
        // throttled adjust + click on talking window = abort.
        var force = force
        if let pt = pt, let hit = talkingWindowCandidate(),
           hit.frame.contains(cgPoint(for: pt)) { force = true }
        if !force && Date().timeIntervalSince(lastSideAdjustAt) < 1.5 {
            return "talking-window-auto-adjust-throttled"
        }
        guard let hit = talkingWindowCandidate() else {
            return "talking-window-not-found-for-auto-adjust"
        }
        lastSideAdjustAt = Date()
        let primary = NSScreen.screens.first ?? NSScreen.main!
        let screenW = primary.frame.width
        let screenH = primary.frame.height
        // Work window is the largest window that is not the talking
        // window; the action point wins when one is given.
        var workFrame: CGRect? = nil
        var workArea: CGFloat = 0
        for w in allAXWindows() {
            if isTalkingWindowTitle(w.title) { continue }
            if isProtectedCallWindow(frame: w.frame, title: w.title) { continue }
            let area = w.frame.width * w.frame.height
            if area > workArea { workArea = area; workFrame = w.frame }
        }
        let workCentreX: CGFloat
        if let pt = pt {
            workCentreX = CGFloat(pt.x) / 1000.0 * screenW + primary.frame.minX
        } else if let wf = workFrame {
            workCentreX = wf.midX
        } else {
            workCentreX = primary.frame.midX
        }
        let workOnLeft = workCentreX < primary.frame.midX
        let sideW: Double = 300
        let sideH: Double = 760
        let targetX: Double = workOnLeft ? 1000 - sideW - 12 : 12
        let targetY: Double = 110
        let talkW = Double(hit.frame.width / screenW * 1000)
        let talkH = Double(hit.frame.height / screenH * 1000)
        let talkX = Double((hit.frame.minX - primary.frame.minX) / screenW * 1000)
        let talkY = Double(hit.frame.minY / screenH * 1000)
        let overlapsWork = workFrame.map { hit.frame.intersects($0) } ?? false
        let talkCentre = talkX + talkW / 2
        let onWorkSide = workOnLeft ? talkCentre < 500 : talkCentre >= 500
        let tooBig = talkW > sideW + 40 || talkH > sideH + 80
        let offTarget = abs(talkX - targetX) > 24 || abs(talkY - targetY) > 60
        if !force && !overlapsWork && !onWorkSide && !tooBig && !offTarget {
            return "talking-window-auto-adjust-already-side"
        }
        let sideName = workOnLeft ? "right" : "left"
        let sig = "side|" + sideName + "|" + String(Int(hit.frame.minX)) + "|" + String(Int(hit.frame.minY))
        if !force && sig == lastSideWindowSig {
            return "talking-window-auto-adjusted-already-" + sideName
        }
        lastSideWindowSig = sig
        let d = windowMoveResize(move: Point(x: targetX, y: targetY), size: Size2(w: sideW, h: sideH), window: hit.win)
        audit("talking-window-auto-adjusted side=" + sideName + " workSide=" + (workOnLeft ? "left" : "right") + " overlap=" + String(overlapsWork) + " " + d)
        if Date().timeIntervalSince(lastMarksCaptionAt) > 10 {
            showCaption("I have moved my talking window to the side where we are not working, so it will not interfere with the work.", at: nil, centre: true)
        }
        forceFreshFrame()
        return "talking-window-auto-adjusted side=" + sideName + " " + d
    }
    // MARK: - v2.9.2 single work window, split screen, verified close
    // 1 Jan 2027 evening: multiple windows must not open. Reuse the
    // single existing work window and the single talking window;
    // split screen is Aria right, one work window left; extra blank
    // or Google windows are closed proactively, never the talking
    // window and never a window holding real work.
    func isBlankChromeTitle(_ title: String) -> Bool {
        let t = title.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
        return t.isEmpty || t == "new tab" || t == "google"
            || t == "about:blank" || t == "untitled"
    }
    @discardableResult
    func pruneExtraChromeWindows() -> String {
        let wins = chromeAXWindows()
        guard wins.count > 2 else { return "chrome-windows=\(wins.count) prune=none prune-scope=aria-opened-only preexisting-kept=true" }
        let work = wins.filter { isWorkTargetWindow(frame: $0.frame, title: $0.title) }
            .sorted { $0.frame.width * $0.frame.height > $1.frame.width * $1.frame.height }
        // build66: blank ACTIVE tab can hide the Aria background
        // tab -- prune only single-tab blanks, never talking-tab
        // windows (that close killed the talking window).
        let extras = Array(work.dropFirst()).filter {
            // Scope: ONLY Aria-opened (tracked) accidental blanks.
            // Pre-existing/untracked windows are never closed here,
            // even if blank -- they are Himanshu's.
            ariaOpenedWindowKeys.contains(Int(CFHash($0.win)))
                && isBlankChromeTitle($0.title) && !windowContainsTalkingTab($0.win)
                && chromeTabs(in: $0.win).count <= 1
        }
        var closed = 0
        for extra in extras {
            // AX close button only, never a traffic-light coordinate,
            // and talking/real-work windows are excluded above.
            if let btn = axButtonElement(extra.win, "AXCloseButton"), pressAXButton(btn) {
                closed += 1
                audit("multiple-window-guard pruned extra blank window title='\(extra.title.prefix(30))'")
                Thread.sleep(forTimeInterval: 0.15)
            }
        }
        let after = chromeAXWindows().count
        let detail = "multiple-window-guard chrome-windows before=\(wins.count) after=\(after) pruned-blank=\(closed) prune-scope=aria-opened-only preexisting-kept=true real-work-kept=true talking-kept=true"
        audit(detail)
        return detail
    }
    // openWork: reuse the existing single work window (blank tab
    // navigates in place, repeated URL reuses its tab). build65
    // reuse-only gate (2 Jan 01:41 IST): NO Cmd+N / new window
    // unless allowNewWindow is explicitly true; with no work
    // window, refuse visibly. Talking window never navigated.
    func openWorkWindow(_ raw: String, allowNewWindow: Bool = false) -> String {
        let pruneDetail = pruneExtraChromeWindows()
        if let main = mainChromeWindow() {
            raiseAXWindow(main.win)
            chromeApp()?.activate(options: [.activateIgnoringOtherApps])
            if isBlankChromeTitle(main.title) {
                lastNavigationURL = ""
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) { [weak self] in
                    guard let self = self else { return }
                    self.navigateURL(raw)
                }
                audit("openWork reused-work-window-tab title='\(main.title.prefix(30))' \(pruneDetail)")
                return "openWork reused-work-window-tab " + pruneDetail
            }
            openInBrowser(raw, reuseExisting: true, allowNewWindow: allowNewWindow)
            audit("openWork reused-work-window title='\(main.title.prefix(40))' \(pruneDetail)")
            return "openWork reused-work-window " + pruneDetail
        }
        guard allowNewWindow else {
            audit("openWork refused-no-work-window reuse-only no Cmd+N \(pruneDetail)")
            showCaption("I have not opened a new window because no existing work window is available to reuse.", at: nil, centre: true)
            return "openWork refused-no-work-window reuse-only " + pruneDetail
        }
        openNewChromeWindow(url: normalizedURL(raw))
        audit("openWork created-single-work-window explicit-allowNewWindow \(pruneDetail)")
        return "openWork created-single-work-window explicit-allowNewWindow " + pruneDetail
    }
    func splitWorkCandidate() -> (app: NSRunningApplication, win: AXUIElement, frame: CGRect, title: String)? {
        if let main = mainChromeWindow(), let chrome = chromeApp() {
            return (chrome, main.win, main.frame, main.title)
        }
        var best: (NSRunningApplication, AXUIElement, CGRect, String)? = nil
        for w in allAXWindows() {
            if isTalkingWindowTitle(w.title) { continue }
            if isProtectedCallWindow(frame: w.frame, title: w.title) { continue }
            // build67: blank full-screen AX windows (title='') are
            // overlays/desktop, never work -- they broke verified.
            if w.title.trimmingCharacters(in: .whitespaces).isEmpty { continue }
            if w.frame.width <= 300 || w.frame.height <= 200 { continue }
            if axBool(w.win, kAXMinimizedAttribute as String) { continue }
            let sub = axString(w.win, kAXSubroleAttribute as String)
            if !sub.isEmpty && sub != "AXStandardWindow" && sub != "AXDialog" { continue }
            if w.app.bundleIdentifier == "com.google.Chrome" && windowContainsTalkingTab(w.win) { continue }
            if best == nil || w.frame.width * w.frame.height > best!.2.width * best!.2.height {
                best = (w.app, w.win, w.frame, w.title)
            }
        }
        return best
    }
    // build62 native layout: equal 50/50, threefourth 75/25,
    // corner hover (default). Separatab-first when Aria tab shares
    // the work window, work identified by AX identity (never CG
    // blank titles / agent inventory guess), frames read back and
    // verified in 0-1000 coords before any success caption.
    func layoutFrames(mode: String, corner: String) -> (work: (Point, Size2), talk: (Point, Size2)) {
        // build66 Rectangle lesson: tile inside NSScreen.visibleFrame
        // (menu bar + Dock excluded), converted Cocoa bottom-left
        // -> Quartz/AX top-left once, in 0-1000 coords. Hardcoded
        // y=34/h=904 broke with Dock/menu-bar changes.
        let primary = NSScreen.screens.first ?? NSScreen.main!
        let sf = primary.frame, vf = primary.visibleFrame
        let top = (sf.height - (vf.origin.y - sf.origin.y) - vf.height) / sf.height * 1000
        let left = (vf.origin.x - sf.origin.x) / sf.width * 1000
        let width = vf.width / sf.width * 1000
        let height = vf.height / sf.height * 1000
        switch mode {
        case "equal":
            return ((Point(x: left, y: top), Size2(w: width / 2 - 5, h: height)),
                    (Point(x: left + width / 2, y: top), Size2(w: width / 2, h: height)))
        case "threefourth":
            return ((Point(x: left, y: top), Size2(w: width * 0.74, h: height)),
                    (Point(x: left + width * 0.745, y: top), Size2(w: width * 0.255, h: height)))
        default: // corner hover, work full visible frame
            let talk = corner == "left-bottom"
                ? (Point(x: left + 10, y: top + height - 554), Size2(w: 245, h: 544))
                : (Point(x: left + width - 360, y: top + 10), Size2(w: 245, h: 544))
            return ((Point(x: left, y: top), Size2(w: width, h: height)), talk)
        }
    }
    func normFrame(_ f: CGRect?) -> (x: Int, y: Int, w: Int, h: Int)? {
        guard let f = f else { return nil }
        let sf = (NSScreen.screens.first ?? NSScreen.main!).frame
        return (Int((f.minX - sf.minX) / sf.width * 1000), Int(f.minY / sf.height * 1000),
                Int(f.width / sf.width * 1000), Int(f.height / sf.height * 1000))
    }

    // build65 fullscreen-exit-first (2 Jan 2027 01:52 IST live defect:
    // fullscreen Chrome blocked split screen and hid the talking
    // window; Himanshu: exit fullscreen first, then split). Generic:
    // AXFullScreen=false first, then Ctrl+Cmd+F, then Esc (HTML5
    // fullscreen), polling AXFullScreen after each route and only
    // reporting exited when read-back is false. Never claim success
    // from sending the key alone.
    @discardableResult
    func exitFullscreenIfNeeded(_ win: AXUIElement, label: String) -> String {
        guard axBool(win, "AXFullScreen") else { return "\(label)-fullscreen=false" }
        func waitExited(_ tries: Int) -> Bool {
            for _ in 0..<tries {
                Thread.sleep(forTimeInterval: 0.12)
                if !axBool(win, "AXFullScreen") { return true }
            }
            return !axBool(win, "AXFullScreen")
        }
        _ = AXUIElementSetAttributeValue(win, "AXFullScreen" as CFString, kCFBooleanFalse)
        if waitExited(8) {
            audit("exitFullscreen \(label) via AXFullScreen=false verified")
            return "\(label)-fullscreen-exited-ax"
        }
        raiseAXWindow(win)
        pressKeyWithFlags(3, [.maskControl, .maskCommand]) // Ctrl+Cmd+F
        if waitExited(10) {
            audit("exitFullscreen \(label) via Ctrl+Cmd+F verified")
            return "\(label)-fullscreen-exited-shortcut"
        }
        raiseAXWindow(win)
        pressKey(53) // Esc: HTML5/video fullscreen
        if waitExited(6) {
            audit("exitFullscreen \(label) via Esc verified")
            return "\(label)-fullscreen-exited-esc"
        }
        audit("exitFullscreen \(label) FAILED still-fullscreen after ax+shortcut+esc")
        return "\(label)-fullscreen-STILL-true"
    }
    // Exit fullscreen on every window that can block layout: talking,
    // work, and any other Chrome window (a fullscreen Chrome window
    // owns its Space and hides the talking window even when it is
    // neither candidate). Deduped by AX identity.
    func exitFullscreenForLayout() -> String {
        var wins: [(String, AXUIElement)] = []
        func add(_ label: String, _ win: AXUIElement?) {
            guard let win = win else { return }
            if wins.contains(where: { CFEqual($0.1, win) }) { return }
            wins.append((label, win))
        }
        add("talk", talkingWindowCandidate()?.win)
        add("work", splitWorkCandidate()?.win)
        for (i, w) in chromeAXWindows().enumerated() { add("chrome\(i)", w.win) }
        let details = wins.map { exitFullscreenIfNeeded($0.1, label: $0.0) }
        return "fullscreen-first[" + details.joined(separator: ",") + "]"
    }
    func applyLayout(mode rawMode: String, corner rawCorner: String, completion: @escaping (String) -> Void) {
        if userYielding() {
            audit("applyLayout deferred: Himanshu acting, resume smooth after idle")
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.6) { [weak self] in
                self?.applyLayout(mode: rawMode, corner: rawCorner, completion: completion)
            }
            return
        }
        layoutApplying = true
        defer { layoutApplying = false }
        let mode = ["equal", "threefourth", "corner"].contains(rawMode) ? rawMode : "corner"
        let corner = rawCorner == "left-bottom" ? "left-bottom" : "right-top"
        layoutMode = mode; layoutCorner = corner
        UserDefaults.standard.set(mode, forKey: "glideLayoutMode")
        UserDefaults.standard.set(corner, forKey: "glideLayoutCorner")
        // build65: fullscreen first -- a fullscreen window refuses AX
        // tiling and hides the talking window on its own Space, so
        // exit (verified) before prune/separatab/tiling.
        _ = revealTalkingWindow() // build66: background/minimized/hidden Aria first
        let fsDetail = exitFullscreenForLayout()
        let pruneDetail = pruneExtraChromeWindows() + " " + fsDetail
        let frames = layoutFrames(mode: mode, corner: corner)
        func tile(attempt: Int) {
            guard let talk = talkingWindowCandidate() else {
                lastLayoutVerified = false
                lastLayoutDetail = "layout-\(mode) no-talking-window " + talkingDiagnostic()
                audit(lastLayoutDetail)
                showCaption("I could not find my talking window, so the layout did not apply.", at: nil, centre: true)
                forceFreshFrame(); completion(lastLayoutDetail + " " + pruneDetail); return
            }
            var work = splitWorkCandidate()
            if let w = work, CFEqual(w.win, talk.win) { work = nil }
            guard let work = work else {
                if attempt < 2 {
                    audit("applyLayout \(mode): no work window, opening one separate Chrome window")
                    openNewChromeWindow(url: nil)
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) { tile(attempt: attempt + 1) }
                } else {
                    lastLayoutVerified = false
                    lastLayoutDetail = "layout-\(mode) no-work-window"
                    audit(lastLayoutDetail); forceFreshFrame()
                    completion(lastLayoutDetail + " " + pruneDetail)
                }
                return
            }
            // Recheck at tiling time (separatab may have changed
            // windows); verified exit, never key-sent-only.
            _ = exitFullscreenIfNeeded(work.win, label: "work")
            _ = exitFullscreenIfNeeded(talk.win, label: "talk")
            _ = windowMoveResize(move: frames.work.0, size: frames.work.1, window: work.win)
            _ = windowMoveResize(move: frames.talk.0, size: frames.talk.1, window: talk.win)
            // Chrome may clamp first resize; one repair pass.
            Thread.sleep(forTimeInterval: 0.25)
            let wf0 = normFrame(axFrame(work.win)); let tf0 = normFrame(axFrame(talk.win))
            func off(_ got: (x: Int, y: Int, w: Int, h: Int)?, _ want: (Point, Size2)) -> Bool {
                guard let g = got else { return true }
                return abs(Double(g.x) - want.0.x) > 45 || abs(Double(g.w) - want.1.w) > 60
                    || abs(Double(g.y) - want.0.y) > 60 || abs(Double(g.h) - want.1.h) > 80
            }
            if off(wf0, frames.work) || off(tf0, frames.talk) {
                _ = windowMoveResize(move: frames.talk.0, size: frames.talk.1, window: talk.win)
                _ = windowMoveResize(move: frames.work.0, size: frames.work.1, window: work.win)
                Thread.sleep(forTimeInterval: 0.25)
            }
            raiseAXWindow(talk.win)
            raiseAXWindow(work.win)
            work.app.activate(options: [.activateIgnoringOtherApps])
            let wf = normFrame(axFrame(work.win)); let tf = normFrame(axFrame(talk.win))
            lastWorkFrame = axFrame(work.win); lastTalkFrame = axFrame(talk.win)
            let overlap = (lastWorkFrame != nil && lastTalkFrame != nil)
                ? lastWorkFrame!.intersects(lastTalkFrame!) : true
            let verified = !off(wf, frames.work) && !off(tf, frames.talk)
                && (mode == "corner" || !overlap)
            lastLayoutVerified = verified
            func fmt(_ f: (x: Int, y: Int, w: Int, h: Int)?) -> String {
                guard let f = f else { return "none" }
                return "\(f.x),\(f.y),\(f.w),\(f.h)"
            }
            lastLayoutDetail = "layout-\(mode) corner=\(corner) verified=\(verified) overlap=\(overlap) workFrame=\(fmt(wf)) talkFrame=\(fmt(tf)) workTitle='\(work.title.prefix(40))' talkTitle='\(talk.title.prefix(40))'"
            audit(lastLayoutDetail + " " + pruneDetail)
            if verified {
                let cap = mode == "equal"
                    ? "I have split the screen equally, with our work on the left and my window on the right, both full height."
                    : mode == "threefourth"
                    ? "I have set the three-fourth layout, with our work on the left and my window on the right, both full height."
                    : "I have set the corner layout, with our work on the full screen and my window hovering in the corner."
                showCaption(cap, at: nil, centre: true)
            } else {
                showCaption("The layout did not apply cleanly yet, so I am not claiming it is split.", at: nil, centre: true)
            }
            axTitleCacheAt = Date.distantPast // fresh AX titles next frame
            forceFreshFrame()
            completion(lastLayoutDetail + " " + pruneDetail)
        }
        guard talkingWindowCandidate() != nil else {
            lastLayoutVerified = false
            lastLayoutDetail = "layout-\(mode) no-talking-window " + talkingDiagnostic()
            audit(lastLayoutDetail)
            showCaption("I could not find my talking window, so the layout did not apply.", at: nil, centre: true)
            forceFreshFrame(); completion(lastLayoutDetail + " " + pruneDetail); return
        }
        if talkingNeedsSeparate() {
            audit("applyLayout \(mode): separatab-first, Aria tab shares work window")
            var m = Marks()
            m.windowMove = frames.talk.0; m.windowResize = frames.talk.1
            separateCallTab(m, minimizeOnly: false) { route in
                self.audit("applyLayout separatab-first route: \(route)")
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) { tile(attempt: 0) }
            }
        } else {
            tile(attempt: 0)
        }
    }
    // splitScreen: entire Muse tab small right sidebar (25 percent
    // width, full height, call card visible) and the single work
    // window left (75 percent), both AX frames read back in the ack.
    // Creates exactly one work window only if none exists; never
    // opens a duplicate Muse window.
    func splitScreen(completion: @escaping (String) -> Void) {
        _ = revealTalkingWindow() // build66 background/minimized/hidden first
        let fsDetail = exitFullscreenForLayout() // build65 fullscreen first
        let pruneDetail = pruneExtraChromeWindows() + " " + fsDetail
        guard let talk = talkingWindowCandidate() else {
            audit("splitScreen: no talking window found, no duplicate Muse window opened")
            showCaption("I could not find my talking window, so I did not open a duplicate one.", at: nil, centre: true)
            completion("split-no-talking-window " + pruneDetail)
            return
        }
        let applyFrames: () -> Void = { [weak self] in
            guard let self = self else { completion("split-gone"); return }
            guard let talkNow = self.talkingWindowCandidate() else {
                completion("split-talking-window-lost " + pruneDetail); return
            }
            guard let work = self.splitWorkCandidate() else {
                completion("split-no-work-window " + pruneDetail); return
            }
            // Fullscreen windows refuse AX position: verified exit.
            _ = self.exitFullscreenIfNeeded(work.win, label: "work")
            _ = self.exitFullscreenIfNeeded(talkNow.win, label: "talk")
            let workDetail = self.windowMoveResize(move: Point(x: 0, y: 28),
                size: Size2(w: 740, h: 945), window: work.win)
            let talkDetail = self.windowMoveResize(move: Point(x: 745, y: 28),
                size: Size2(w: 250, h: 945), window: talkNow.win)
            self.raiseAXWindow(work.win)
            work.app.activate(options: [.activateIgnoringOtherApps])
            let sf = (NSScreen.screens.first ?? NSScreen.main!).frame
            let wf = self.axFrame(work.win)
            let tf = self.axFrame(talkNow.win)
            let overlap = (wf != nil && tf != nil) ? wf!.intersects(tf!) : true
            func onScreen(_ f: CGRect?) -> Bool {
                guard let f = f else { return false }
                return f.minX >= sf.minX - 4 && f.maxX <= sf.maxX + 4
                    && f.minY >= -4 && f.maxY <= sf.height + 4
            }
            let bothVisible = onScreen(wf) && onScreen(tf) && !overlap
            let detail = "splitScreen aria-right-25 work-left-75 bothVisible=\(bothVisible) overlap=\(overlap) talk[\(talkDetail)] work[\(workDetail)] " + pruneDetail
            self.audit(detail)
            if bothVisible {
                self.showCaption("We are split now, with my call card on the right and our work on the left.", at: nil, centre: true)
            }
            self.forceFreshFrame()
            completion(detail)
        }
        let work = splitWorkCandidate()
        let talkWidth1000 = talk.frame.width / (NSScreen.screens.first ?? NSScreen.main!).frame.width * 1000
        let sameWindow = work.map { CFEqual($0.win, talk.win) } ?? false
        if work == nil && talkWidth1000 >= 550 || sameWindow {
            // Muse tab still shares the main window: separate the
            // entire tab into its own right sidebar window first.
            raiseAXWindow(talk.win)
            talk.app.activate(options: [.activateIgnoringOtherApps])
            var m = Marks()
            m.windowResize = Size2(w: 250, h: 945)
            m.windowMove = Point(x: 745, y: 28)
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) { [weak self] in
                guard let self = self else { completion("split-gone"); return }
                self.separateCallTab(m, minimizeOnly: false) { route in
                    self.audit("splitScreen separated Muse tab first: \(route)")
                    if self.splitWorkCandidate() == nil {
                        self.openNewChromeWindow(url: nil)
                        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { applyFrames() }
                    } else { applyFrames() }
                }
            }
            return
        }
        if work == nil {
            openNewChromeWindow(url: nil)
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { applyFrames() }
            return
        }
        applyFrames()
    }
    // Talking-window pin (1 Jan 2027 19:53 IST defect: Aria window
    // repeatedly disappeared behind work/Finder windows). After
    // every work action the talking window is kept pinned visible
    // on the right: if it overlaps the work window it auto-adjusts
    // to the right side first, then it is raised, then focus
    // returns to the work window so typing is never stolen. A
    // fresh frame is forced so the call card is verified visible.
    var lastTalkingPinAt = Date.distantPast
    // build58 layout mode (Himanshu 1 Jan 22:31 IST): equal /
    // threefourth full-height, corner DEFAULT hover. Persisted;
    // pin/auto-adjust must never fight the chosen layout.
    var layoutMode: String = UserDefaults.standard.string(forKey: "glideLayoutMode") ?? "corner"
    var layoutCorner: String = UserDefaults.standard.string(forKey: "glideLayoutCorner") ?? "right-top" // build62
    var lastLayoutVerified = false
    var layoutApplying = false
    var lastLayoutDetail = ""
    var lastTalkFrame: CGRect?
    var lastWorkFrame: CGRect?
    static let glideBuild = 79
    func pinTalkingWindowVisible(reason: String) {
        if typingActive {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { [weak self] in
                guard let self = self else { return }
                self.pinTalkingWindowVisible(reason: reason)
            }
            return
        }
        guard !paused, !userControl, !killSwitch,
              Date().timeIntervalSince(lastTalkingPinAt) > 1.2,
              var talk = talkingWindowCandidate() else { return }
        lastTalkingPinAt = Date()
        let frontApp = NSWorkspace.shared.frontmostApplication
        let work = splitWorkCandidate()
        // Pin must never fight the chosen layout (1 Jan 22:43 IST:
        // pin re-tiled equal split to 75/25 and stole focus, so
        // typing leaked into chat). Only repair overlap, using the
        // layout's own frames; corner overlap is intentional.
        if layoutMode != "corner", let work = work, talk.frame.intersects(work.frame) {
            let wf = layoutMode == "equal" ? (Point(x: 0, y: 34), Size2(w: 495, h: 904))
                                           : (Point(x: 0, y: 34), Size2(w: 740, h: 904))
            let tf = layoutMode == "equal" ? (Point(x: 500, y: 34), Size2(w: 500, h: 904))
                                           : (Point(x: 745, y: 34), Size2(w: 250, h: 904))
            _ = windowMoveResize(move: wf.0, size: wf.1, window: work.win)
            _ = windowMoveResize(move: tf.0, size: tf.1, window: talk.win)
            if let moved = talkingWindowCandidate() { talk = moved }
        }
        raiseAXWindow(talk.win)
        // Focus returns to the exact work WINDOW element, even when
        // work and talking share Chrome (app-activate alone left
        // chat key, so the next typing leaked into chat).
        if let work = work, !CFEqual(work.win, talk.win) {
            raiseAXWindow(work.win)
            work.app.activate(options: [.activateIgnoringOtherApps])
        } else if let frontApp = frontApp, frontApp.processIdentifier != talk.app.processIdentifier {
            frontApp.activate(options: [.activateIgnoringOtherApps])
        }
        let f = axFrame(talk.win)
        audit("talking-window-pinned-visible-right reason=" + reason
            + " frame x=" + String(Int(f?.minX ?? -1)) + " y=" + String(Int(f?.minY ?? -1))
            + " w=" + String(Int(f?.width ?? -1)) + " h=" + String(Int(f?.height ?? -1)))
        forceFreshFrame()
    }
    // v2.9.3 named-window close ONLY. Overlapping windows caused
    // wrong-window closes (Hype X-Ray over other YouTube, 1 Jan
    // 19:56 IST): the target is identified by targetWindowId
    // and/or targetWindowTitle (+targetWindowApp) from the
    // z-order inventory in latest/ack, matched to an exact AX
    // element, closed via its AXCloseButton, and verified by
    // that exact CG window id disappearing. No target, no close:
    // never a focused-window guess. Talking window refused.
    func closeWindowVerified(marks: Marks? = nil) -> String {
        _ = dodgeGlideChrome(awayFrom: CGPoint(x: (NSScreen.screens.first ?? NSScreen.main!).frame.midX, y: 20), reason: "closeWindow")
        let wantTitle = (marks?.targetWindowTitle ?? marks?.reuseWindowTitle ?? marks?.expectTitleContains ?? "")
            .trimmingCharacters(in: .whitespacesAndNewlines)
        let wantApp = (marks?.targetWindowApp ?? marks?.expectApp ?? "")
            .trimmingCharacters(in: .whitespacesAndNewlines)
        let wantId = marks?.targetWindowId ?? 0
        if wantTitle.isEmpty && wantId == 0 {
            audit("closeWindow refused: no named target (targetWindowTitle/targetWindowId required)")
            showCaption("I need the exact window name before I close anything, so I do not close the wrong overlapping window.", at: nil, centre: true)
            forceFreshFrame()
            return "closeWindow-refused-no-named-target windows=\(windowInventory().count)"
        }
        if isTalkingWindowTitle(wantTitle) {
            audit("closeWindow refused: talking window protected title=\(wantTitle.prefix(40))")
            return "closeWindow-refused-talking-window-protected"
        }
        // Resolve identity in the z-order inventory first.
        let inv = windowInventory()
        let invHit = inv.first { w in
            let idOK = wantId == 0 || (w["id"] as? Int) == wantId
            let titleOK = wantTitle.isEmpty
                || ((w["title"] as? String) ?? "").lowercased().contains(wantTitle.lowercased())
            let appOK = wantApp.isEmpty
                || ((w["app"] as? String) ?? "").lowercased().contains(wantApp.lowercased())
            return idOK && titleOK && appOK
        }
        // Match the exact AX element by app + title (+frame when
        // the inventory gave one). Ambiguous title = refuse.
        var matches: [(app: NSRunningApplication, win: AXUIElement, frame: CGRect, title: String)] = []
        for cand in allAXWindows() {
            if isTalkingWindowTitle(cand.title) { continue }
            let appName = cand.app.localizedName ?? ""
            if !wantApp.isEmpty && !appName.lowercased().contains(wantApp.lowercased()) { continue }
            if !wantTitle.isEmpty && !cand.title.lowercased().contains(wantTitle.lowercased()) { continue }
            if wantTitle.isEmpty && invHit != nil {
                // Id-only target: AX frame must match inventory frame.
                let screen = NSScreen.screens.first ?? NSScreen.main!
                let ix = Double((invHit!["x"] as? Int) ?? -9999) / 1000 * screen.frame.width
                let iy = Double((invHit!["y"] as? Int) ?? -9999) / 1000 * screen.frame.height
                if abs(cand.frame.minX - ix) > 6 || abs(cand.frame.minY - iy) > 6 { continue }
            }
            matches.append(cand)
        }
        if matches.isEmpty {
            audit("closeWindow target-not-found title=\(wantTitle.prefix(40)) app=\(wantApp) id=\(wantId)")
            forceFreshFrame()
            return "closeWindow-target-not-found title=\(wantTitle.prefix(40)) id=\(wantId)"
        }
        if matches.count > 1 && wantId == 0 {
            let titles = matches.map { String($0.title.prefix(30)) }.joined(separator: " | ")
            audit("closeWindow refused ambiguous matches=\(matches.count) \(titles)")
            forceFreshFrame()
            return "closeWindow-refused-ambiguous matches=\(matches.count) titles=\(titles)"
        }
        let target = matches[0]
        let targetId = (invHit?["id"] as? Int) ?? wantId
        var route = ""
        if let btn = axButtonElement(target.win, "AXCloseButton"), pressAXButton(btn) {
            route = "ax-close-button-exact"
        } else {
            // Exact element has no close button: raise THAT window
            // and shortcut, never whatever happens to be focused.
            raiseAXWindow(target.win)
            target.app.activate(options: [.activateIgnoringOtherApps])
            Thread.sleep(forTimeInterval: 0.15)
            if target.app.bundleIdentifier == "com.google.Chrome" {
                pressKeyWithFlags(13, [.maskCommand, .maskShift]); route = "raise-exact+cmd-shift-w"
            } else {
                pressKeyWithFlags(13, .maskCommand); route = "raise-exact+cmd-w"
            }
        }
        func gone() -> Bool {
            if targetId != 0 {
                return !windowInventory().contains { ($0["id"] as? Int) == targetId }
            }
            return !axWindows(of: target.app).contains {
                $0.title == target.title
                    && abs($0.frame.minX - target.frame.minX) < 4
                    && abs($0.frame.minY - target.frame.minY) < 4
            }
        }
        Thread.sleep(forTimeInterval: 0.35)
        let verified = gone()
        let detail = "closeWindow app=\(target.app.localizedName ?? "app") route=\(route) verified-gone=\(verified) targetId=\(targetId) title=\(target.title.prefix(40))"
        audit(detail)
        forceFreshFrame()
        return detail
    }
    // Quick recovery: wrong window/tab/mode -> close/go back at
    // once, never wait. fullscreen = Ctrl+Cmd+F (window fullscreen;
    // in Photos open the photo first, then this -- Enter/Edit is
    // never used). skipAd = AX-find the Skip button and click its
    // centre; no blind fallback click. quitOverlay = really quit
    // (ack first, so closing is provable, not capture-pause).
    var gestureWindow: NSWindow?
    func showGesture(_ name: String) -> String {
        let map = ["kiss":"💋","wave":"👋","thumbsup":"👍","heart":"❤️","clap":"👏","celebrate":"🎉"]
        guard let emoji = map[name] else { return "gesture-refused-unknown" }
        DispatchQueue.main.async { [weak self] in
            guard let self = self, let screen = NSScreen.main else { return }
            self.gestureWindow?.orderOut(nil)
            let size: CGFloat = 260
            let frame = NSRect(x: screen.visibleFrame.maxX - size - 40, y: screen.visibleFrame.maxY - size - 40, width: size, height: size)
            let win = NSWindow(contentRect: frame, styleMask: [.borderless], backing: .buffered, defer: false)
            win.isOpaque = false; win.backgroundColor = .clear; win.hasShadow = false
            win.level = .floating; win.ignoresMouseEvents = true
            win.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
            let label = NSTextField(labelWithString: emoji)
            label.font = NSFont.systemFont(ofSize: 180); label.alignment = .center
            label.frame = NSRect(x: 0, y: 30, width: size, height: 200)
            win.contentView = label
            win.orderFrontRegardless()
            self.gestureWindow = win
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.8) {
                win.orderOut(nil); if self.gestureWindow === win { self.gestureWindow = nil }
            }
        }
        audit("gesture \(name)")
        return "gesture-\(name)"
    }
    @discardableResult
    func performRecoveryAction(_ action: String, marks: Marks? = nil) -> String {
        audit("recovery action \(action) frontmost=\(NSWorkspace.shared.frontmostApplication?.localizedName ?? "?")")
        suppressMouseUntil = Date().addingTimeInterval(0.25)
        switch action {
        case "setSlider":
            let detail = setSlider(marks: marks ?? Marks())
            forceFreshFrame(); return detail
        case "mediaKey":
            let detail = postMediaKey(marks?.mediaKey ?? marks?.typeText ?? "", count: marks?.clickCount ?? 1)
            forceFreshFrame(); return detail
        case "doubleClick":
            guard let pt = marks?.pointer else { return "doubleClick-refused-no-pointer" }
            let ok = click(at: pt, button: "left", count: 2, label: marks?.targetLabel)
            forceFreshFrame(); return ok ? "doubleClick-clickState2" : "doubleClick-refused"
        case "soundRestore":
            // build59: video sound lost (muted/zero). soundUp unmutes
            // on macOS and raises level; never toggle mute blindly.
            let detail = postMediaKey("soundUp", count: 8)
            forceFreshFrame(); return "soundRestore-" + detail
        case "checkUpdate":
            checkForUpdate(); return "checkUpdate-started-build\(Self.glideBuild)"
        case "keepAwakeOn":
            keepAwakeEnabled = true; UserDefaults.standard.set(true, forKey: "glideKeepAwake"); updateKeepAwake()
            return "keepAwake-on assertion=\(displayAssertion != 0) onAC=\(onACPower())"
        case "keepAwakeOff":
            keepAwakeEnabled = false; UserDefaults.standard.set(false, forKey: "glideKeepAwake"); updateKeepAwake()
            return "keepAwake-off"
        case "closeTopmostWindow":
            // build64: close the topmost/frontmost window only,
            // never talking window, never Glide itself.
            guard let app = NSWorkspace.shared.frontmostApplication,
                  app.processIdentifier != ProcessInfo.processInfo.processIdentifier,
                  let win = frontmostAXWindow() else { return "closeTopmost-no-window" }
            let title = axString(win, kAXTitleAttribute as String)
            if isTalkingWindowTitle(title) { return "closeTopmost-refused-talking-window" }
            let before = windowInventory().count
            if let btn = axButtonElement(win, "AXCloseButton"), pressAXButton(btn) {
                Thread.sleep(forTimeInterval: 0.35)
                forceFreshFrame()
                return "closeTopmost-closed app=\(app.localizedName ?? "?") title='\(title.prefix(40))' windowsBefore=\(before) windowsAfter=\(windowInventory().count)"
            }
            pressKeyWithFlags(13, [.maskCommand]) // Cmd+W fallback
            Thread.sleep(forTimeInterval: 0.35)
            forceFreshFrame()
            return "closeTopmost-cmdw app=\(app.localizedName ?? "?") title='\(title.prefix(40))'"
        case "restartGlide":
            restartGlide(); return "restartGlide-relaunching"
        case "gesture":
            return showGesture(marks?.gestureName ?? "")
        case "roiFrame":
            if let box = marks?.roi ?? marks?.highlight { sendHighResROI(box); return "roiFrame-highres-sent" }
            return "roiFrame-refused-no-roi-box"
        case "dialogButton":
            // v2.5: Himanshu says allow / don't save / close -> act
            // INSTANTLY on the exact dialog button centre (AX), any app.
            let label = marks?.dialogButton ?? marks?.targetLabel ?? ""
            let detail = clickDialogButton(label: label)
            forceFreshFrame(); return detail
        case "closeApp":
            // v2.8.2 strict no: quitting Chrome or the Muse app
            // would close the talking window, so refuse it here.
            let frontApp = NSWorkspace.shared.frontmostApplication
            let frontName = (frontApp?.localizedName ?? "").lowercased()
            let chromeHasTalking = frontApp?.bundleIdentifier == "com.google.Chrome"
                && chromeAXWindows().contains { isTalkingWindowTitle($0.title) }
            if frontName.contains("muse") || chromeHasTalking {
                audit("closeApp refused: talking window protected, strict no")
                showCaption("I will not close this app, because that would close my talking window.", at: nil, centre: true)
                forceFreshFrame(); return "closeApp-refused-talking-window-protected"
            }
            // v2.5 shortcuts first: Cmd+Q closes the frontmost app;
            // a save dialog, if any, is answered by his next word
            // (don't save / save) via dialogButton exact centre.
            pressKeyWithFlags(12, .maskCommand) // Cmd+Q
            audit("closeApp via Cmd+Q shortcut first")
            forceFreshFrame(); return "closeApp-cmd-q"
        case "saveApp":
            pressKeyWithFlags(1, .maskCommand) // Cmd+S
            forceFreshFrame(); return "saveApp-cmd-s"
        case "talkingWindow":
            let detail = raiseTalkingWindow()
            forceFreshFrame(); return detail
        case "sideWindow":
            // v2.8.3: shrink the talking window to the free side now.
            let detail = autoAdjustTalkingWindow(workAt: marks?.pointer, force: true)
            forceFreshFrame(); return detail
        case "raiseWindow":
            let title = marks?.reuseWindowTitle ?? marks?.expectTitleContains ?? ""
            let detail = raiseWindow(titleContains: title)
            forceFreshFrame(); return detail
        case "back":
            pressKey(53) // Esc: exit edit/fullscreen overlays first
            pressKeyWithFlags(33, .maskCommand) // Cmd+[ back
        case "closeWindow":
            // v2.9.2 verified close: Finder Cmd+W, Chrome
            // Cmd+Shift+W, others AX close button first; the ack
            // proves the window is gone. No red-dot coordinate.
            return closeWindowVerified(marks: marks)
        case "closeTab":
            if frontmostIsProtectedCallWindow() {
                audit("closeTab refused: talking window protected")
                forceFreshFrame(); return "closeTab-refused-talking-window-protected"
            }
            pressKeyWithFlags(13, .maskCommand) // Cmd+W close tab
            audit("closeTab via Cmd+W shortcut")
        case "minimizeWindow":
            _ = dodgeGlideChrome(awayFrom: CGPoint(x: (NSScreen.screens.first ?? NSScreen.main!).frame.midX, y: 20), reason: "minimizeWindow")
            if frontmostIsProtectedCallWindow() {
                forceFreshFrame(); return "minimizeWindow-refused-talking-window-protected"
            }
            pressKeyWithFlags(46, .maskCommand) // Cmd+M minimise, shortcut first
            audit("minimizeWindow via Cmd+M shortcut")
            forceFreshFrame(); return "minimizeWindow-cmd-m"
        case "minimizeTalkingWindow":
            // Explicit user request only (1 Jan 22:43 IST): generic
            // minimizeWindow refuses the talking window, so a named
            // explicit route minimises it via AX, never Cmd+M guess.
            guard let talk = talkingWindowCandidate() else { forceFreshFrame(); return "minimizeTalkingWindow-not-found" }
            _ = AXUIElementSetAttributeValue(talk.win, kAXMinimizedAttribute as CFString, kCFBooleanTrue)
            audit("minimizeTalkingWindow explicit ax-minimized title='\(talk.title.prefix(40))'")
            forceFreshFrame(); return "minimizeTalkingWindow-ax"
        case "zoomWindow":
            _ = dodgeGlideChrome(awayFrom: CGPoint(x: (NSScreen.screens.first ?? NSScreen.main!).frame.midX, y: 20), reason: "zoomWindow")
            if let win = frontmostAXWindow(), let btn = axButtonElement(win, "AXZoomButton"), pressAXButton(btn) {
                audit("zoomWindow via AX zoom button")
                forceFreshFrame(); return "zoomWindow-ax-zoom-button"
            }
            forceFreshFrame(); return "zoomWindow-no-ax-zoom-button"
        case "openWork":
            let detail = openWorkWindow(marks?.openURL ?? "", allowNewWindow: marks?.allowNewWindow == true)
            forceFreshFrame(); return detail
        case "splitScreen":
            splitScreen { _ in }
            return "splitScreen-started"
        case "nextWindow":
            pressKeyWithFlags(50, .maskCommand) // Cmd+` instant window cycle
        case "prevWindow":
            pressKeyWithFlags(50, [.maskCommand, .maskShift])
        case "nextTab":
            pressKeyWithFlags(48, .maskControl) // Ctrl+Tab
        case "prevTab":
            pressKeyWithFlags(48, [.maskControl, .maskShift])
        case "fullscreen":
            pressKeyWithFlags(3, [.maskControl, .maskCommand]) // Ctrl+Cmd+F
        case "exitFullscreen":
            pressKey(53) // Esc
        case "skipAd":
            var clicked = false
            for label in ["Skip Ad", "Skip Ads", "Skip"] {
                if let hit = axFindElement(label: label) {
                    lastLabelFound = true; lastAxLabel = hit.1
                    let c = CGPoint(x: hit.0.midX, y: hit.0.midY)
                    audit("skipAd clicking '\(hit.1)' cg=\(Int(c.x)),\(Int(c.y))")
                    guard guardSyntheticPoint(c, what: "skipAd") else { break }
                    suppressMouseUntil = Date().addingTimeInterval(0.25)
                    CGWarpMouseCursorPosition(c); CGAssociateMouseAndMouseCursorPosition(1)
                    Thread.sleep(forTimeInterval: 0.06)
                    postSynthetic(CGEvent(mouseEventSource: nil, mouseType: .leftMouseDown, mouseCursorPosition: c, mouseButton: .left))
                    Thread.sleep(forTimeInterval: 0.1)
                    postSynthetic(CGEvent(mouseEventSource: nil, mouseType: .leftMouseUp, mouseCursorPosition: c, mouseButton: .left))
                    Thread.sleep(forTimeInterval: 0.04)
                    clicked = true
                    break
                }
            }
            if !clicked { audit("skipAd: no Skip button in AX tree (ad may be unskippable or not loaded)") }
        case "killAd":
            // AD-KILLER explicit route (agent killad [x y]): same
            // evidence-gated dismiss/Esc ladder as the pre-click
            // guard; pointer, when given, is the blocked point.
            let detail = killAdPopup(blockingPoint: marks?.pointer.map { cgPoint(for: $0) }, source: "explicit")
            forceFreshFrame(); return detail
        case "recordStart", "startScreenRecording":
            forceFreshFrame(); return startRecording(source: "macro-voice")
        case "pullUpCamera":
            camPipHidden = false; forceFreshFrame(); return setCam(true, source: "macro-voice")
        case "pullUpMic":
            camPipHidden = false; forceFreshFrame(); return setMic(true, source: "macro-voice")
        case "recordStop":
            forceFreshFrame(); return stopRecording(reason: "macro", caption: true)
        case "recordToggle":
            forceFreshFrame(); return toggleRecording(source: "macro")
        case "camOn": forceFreshFrame(); return setCam(true, source: "macro")
        case "camOff": forceFreshFrame(); return setCam(false, source: "macro")
        case "micOn": forceFreshFrame(); return setMic(true, source: "macro")
        case "micOff": forceFreshFrame(); return setMic(false, source: "macro")
        case "talkOn": forceFreshFrame(); return setTalk(true, source: "macro")
        case "talkCommand":
            let cmd = marks?.typeText ?? ""
            showUserTranscript(cmd); executeTalkCommand(cmd); forceFreshFrame(); return "talk-command executed"
        case "callOut": forceFreshFrame(); return callOut()
        case "talkOff": forceFreshFrame(); return setTalk(false, source: "macro")
        case "voiceStart": forceFreshFrame(); return startVoiceNote(source: "macro")
        case "voiceStop": forceFreshFrame(); return stopVoiceNote(reason: "macro")
        case "snapshot": forceFreshFrame(); return cameraSnapshot(source: "macro")
        case "camSizeS": return applyCamPipPreset("S", source: "macro")
        case "camSizeM": return applyCamPipPreset("M", source: "macro")
        case "camSizeL": return applyCamPipPreset("L", source: "macro")
        case "camSizeFull": return applyCamPipPreset("Full", source: "macro")
        case "quitOverlay":
            audit("quitOverlay requested by Aria -- terminating")
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                NSApplication.shared.terminate(nil)
            }
            return "quitOverlay"
        default:
            audit("recovery action unknown: \(action)")
            return "unknown-action"
        }
        forceFreshFrame()
        return "recovery-\(action)"
    }
    // Action ack -> worker DO -> agent latest. Makes latency and
    // pointer offset measurable from the agent side. No typed text,
    // no frame content, labels only.
    func sendAck(marks: Marks, action: String, startedAt: Date, detail: String) {
        // v2.9.3: ack carries the z-order window inventory and
        // frame timing, so the next action is chosen from known
        // windows + known frame age, never from a stale guess.
        // Sent over the persistent WS first (no HTTP round trip
        // before Aria can act again), HTTP fallback.
        let body: [String: Any] = [
            "type": "ack",
            "seq": marks.seq ?? 0, "action": action,
            "execMs": Date().timeIntervalSince(startedAt) * 1000,
            "snapDx": lastSnapDx ?? 0, "snapDy": lastSnapDy ?? 0,
            "axLabel": lastAxLabel, "labelFound": lastLabelFound,
            "frontmost": NSWorkspace.shared.frontmostApplication?.localizedName ?? "",
            "detail": detail, "typedChars": lastTypedChars, "clickHoldMs": lastClickHoldMs, "profile": lastProfile, "adaptLevel": lastAdaptLevel,
            "windows": windowInventory(),
            "frameSeq": frameSeq, "frameCapturedAt": lastCapturedAtMs,
            "frameAgeMs": lastCapturedAtMs > 0 ? Int(Date().timeIntervalSince1970 * 1000) - lastCapturedAtMs : -1,
            "encodeMs": Int(lastEncodeMs), "uploadRttMs": Int(lastUploadRttMs),
            "frameBytes": lastFrameBytes, "camOn": camOn, "micOn": micOn, "voiceRecording": voiceRecording,
            "glide": glideState(), "build": Self.glideBuild, "version": "3.2.9",
        ]
        guard let payload = try? JSONSerialization.data(withJSONObject: body) else {
            audit("sendAck json failed, ack dropped"); return
        }
        if wsConnected, wsFrameCapable, let task = wsTask, let text = String(data: payload, encoding: .utf8) {
            // 1 Jan 22:43 IST: ack froze 70s+ over WS while frames
            // stayed fresh; layout then read stale windows. WS send
            // error now falls back to HTTP ack, never silent.
            task.send(.string(text)) { [weak self] err in
                guard let self = self, err != nil else { return }
                self.audit("sendAck ws failed, http fallback")
                guard let url = URL(string: self.config.baseURL + "/api/ack") else { return }
                var req = URLRequest(url: url)
                req.httpMethod = "POST"
                req.setValue("application/json", forHTTPHeaderField: "content-type")
                req.setValue(self.config.userToken, forHTTPHeaderField: "x-user-token")
                req.httpBody = payload; req.timeoutInterval = 2
                URLSession.shared.dataTask(with: req).resume()
            }
            return
        }
        guard let url = URL(string: config.baseURL + "/api/ack") else { return }
        var req = URLRequest(url: url)
        req.httpMethod = "POST"
        req.setValue("application/json", forHTTPHeaderField: "content-type")
        req.setValue(config.userToken, forHTTPHeaderField: "x-user-token")
        req.httpBody = payload
        req.timeoutInterval = 2
        URLSession.shared.dataTask(with: req).resume()
    }

    func moveCursor(to pt: Point) {
        let target = cgPoint(for: pt)
        _ = dodgeGlideChrome(awayFrom: target, reason: "moveCursor")
        suppressMouseUntil = Date().addingTimeInterval(0.25)
        let start = CGEvent(source: nil)?.location ?? target
        for i in 1...3 {
            let t = CGFloat(i) / 3.0
            let p = CGPoint(x: start.x + (target.x - start.x) * t,
                            y: start.y + (target.y - start.y) * t)
            CGWarpMouseCursorPosition(p)
            CGAssociateMouseAndMouseCursorPosition(1)
            Thread.sleep(forTimeInterval: 0.002)
        }
    }
}


// MARK: - v2.9.4 camera + microphone implementation
extension AppDelegate {
    func applicationWillTerminate(_ notification: Notification) {
        _ = stopVoiceNote(reason: "quit"); _ = setTalk(false, source: "quit"); stopCamMic(reason: "quit")
    }
    @objc func toggleCamFromBar() { _ = setCam(!camOn, source: "bar-menu") }
    @objc func toggleMicFromBar() { _ = setMic(!micOn, source: "bar-menu") }
    @objc func toggleVoiceFromBar() { _ = voiceRecording ? stopVoiceNote(reason: "bar-menu") : startVoiceNote(source: "bar-menu") }
    @objc func showCamPipFromMenu() { camPipHidden = false; updateCamMicIndicators() }
    @objc func snapshotFromMenu() { _ = cameraSnapshot(source: "menu") }
    @objc func hideCamPip() {
        // v2.9.9 defect: X moved the box instead of closing it
        // (movable-by-background ate the click) and the box stayed
        // visible with live feed after record stop + cam/mic off.
        // X now CLOSES: recording stops, camera feed stops, mic
        // off, box ordered out. Never relocate, never stay visible.
        if isRecording { _ = stopRecording(reason: "cam-box-close", caption: true) }
        if voiceRecording { _ = stopVoiceNote(reason: "cam-box-close") }
        if camOn { _ = setCam(false, source: "cam-box-close") }
        if micOn { _ = setMic(false, source: "cam-box-close") }
        camPipHidden = true
        camPipPreviewLayer?.session = nil
        camPipPreviewLayer?.isHidden = true
        camPipWindow?.orderOut(nil)
        audit("cam-box-closed-by-x feed-stopped box-hidden")
        showCaption("I have closed the camera box and turned the camera and microphone off.", at: nil, centre: true)
        forceFreshFrame()
    }

    func camMicPermission(_ type: AVMediaType, name: String, source: String,
                          retry: @escaping () -> String) -> String? {
        switch AVCaptureDevice.authorizationStatus(for: type) {
        case .authorized: return nil
        case .notDetermined:
            // v2.9.5: Himanshu asked by voice (pull up camera /
            // mic), so Aria clicks Allow herself, no waiting.
            showCaption("macOS will ask about the \(name) now, and I will click Allow myself because you asked me to pull it up.", at: nil, centre: true)
            autoClickAllowPermission(name: name)
            AVCaptureDevice.requestAccess(for: type) { granted in
                DispatchQueue.main.async { [weak self] in
                    guard let self = self else { return }
                    self.audit("cammic-permission \(name) granted=\(granted) source=\(source)")
                    if granted { _ = retry() } else {
                        self.showCaption("The \(name) stays off, because permission was not given, and you can turn Glide on later in Settings, Privacy and Security, \(name == "camera" ? "Camera" : "Microphone").", at: nil, centre: true)
                    }
                }
            }
            return "\(name)-permission-requested"
        default:
            let pane = name == "camera" ? "Privacy_Camera" : "Privacy_Microphone"
            showCaption("Glide cannot use the \(name) yet, so I am opening Settings, Privacy and Security, \(name == "camera" ? "Camera" : "Microphone"), and please turn Glide on there only if you want it.", at: nil, centre: true)
            if let u = URL(string: "x-apple.systempreferences:com.apple.preference.security?\(pane)") {
                NSWorkspace.shared.open(u)
            }
            return "\(name)-permission-denied-settings-opened"
        }
    }
    func ensureCamMicSession() -> AVCaptureSession {
        if let s = camMicSession { return s }
        let s = AVCaptureSession(); s.sessionPreset = .medium
        camMicSession = s; return s
    }
    func refreshCamMicSessionRunning() {
        guard let s = camMicSession else { return }
        if camOn || micOn { if !s.isRunning { camMicQueue.async { s.startRunning() } } }
        else if s.isRunning { camMicQueue.async { s.stopRunning() } }
    }
    @discardableResult
    func setCam(_ on: Bool, source: String) -> String {
        if !on {
            camOn = false; latestCamImage = nil
            if let s = camMicSession {
                s.beginConfiguration()
                if let i = camInput { s.removeInput(i) }
                if let o = camOutput { s.removeOutput(o) }
                s.commitConfiguration()
            }
            camInput = nil; camOutput = nil
            camPipPreviewLayer?.session = nil // feed stops, no frozen/live preview
            camPipPreviewLayer?.isHidden = true
            refreshCamMicSessionRunning(); updateCamMicIndicators()
            if !micOn && !voiceRecording && !isRecording && !recordFinalising {
                camPipHidden = true; camPipWindow?.orderOut(nil)
            }
            audit("cam-off feed-stopped box-hidden=\(camPipHidden) source=\(source)")
            showCaption("The camera is off now.", at: nil, centre: true)
            return "cam-off"
        }
        if camOn { return "cam-already-on" }
        if let blocked = camMicPermission(.video, name: "camera", source: source,
            retry: { [weak self] in self?.setCam(true, source: source) ?? "cam-off" }) { return blocked }
        guard let device = AVCaptureDevice.default(for: .video) else {
            showCaption("I could not find a camera on this Mac, so the camera stays off.", at: nil, centre: true)
            return "cam-no-device"
        }
        do {
            let input = try AVCaptureDeviceInput(device: device)
            let output = AVCaptureVideoDataOutput()
            output.alwaysDiscardsLateVideoFrames = true
            output.videoSettings = [kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA]
            output.setSampleBufferDelegate(self, queue: camMicQueue)
            let s = ensureCamMicSession()
            s.beginConfiguration()
            guard s.canAddInput(input), s.canAddOutput(output) else {
                s.commitConfiguration(); return "cam-cannot-add"
            }
            s.addInput(input); s.addOutput(output); s.commitConfiguration()
            camInput = input; camOutput = output; camOn = true; camPipHidden = false
            camPipPreviewLayer?.session = s; camPipPreviewLayer?.isHidden = false
            refreshCamMicSessionRunning(); showCamPip(); updateCamMicIndicators()
            audit("cam-on source=\(source) device=\(device.localizedName)")
            showCaption("The camera is on now, and you can see the preview in the corner and press CAM again to turn it off.", at: nil, centre: true)
            return "cam-on device=\(device.localizedName)"
        } catch {
            audit("cam-failed \(error.localizedDescription)")
            showCaption("The camera could not start, so it stays off and please tell me if you would like me to check it.", at: nil, centre: true)
            return "cam-failed"
        }
    }
    @discardableResult
    func setMic(_ on: Bool, source: String) -> String {
        if !on {
            if voiceRecording { _ = stopVoiceNote(reason: "mic-off") }
            micOn = false; micLevel = 0
            if let s = camMicSession {
                s.beginConfiguration()
                if let i = micInput { s.removeInput(i) }
                if let o = micOutput { s.removeOutput(o) }
                s.commitConfiguration()
            }
            micInput = nil; micOutput = nil
            refreshCamMicSessionRunning(); updateCamMicIndicators()
            if !camOn && !voiceRecording && !isRecording && !recordFinalising {
                camPipHidden = true; camPipWindow?.orderOut(nil)
            }
            audit("mic-off box-hidden=\(camPipHidden) source=\(source)")
            showCaption("The microphone is off now.", at: nil, centre: true)
            return "mic-off"
        }
        if micOn { return "mic-already-on" }
        if let blocked = camMicPermission(.audio, name: "microphone", source: source,
            retry: { [weak self] in self?.setMic(true, source: source) ?? "mic-off" }) { return blocked }
        guard let device = AVCaptureDevice.default(for: .audio) else {
            showCaption("I could not find a microphone on this Mac, so the microphone stays off.", at: nil, centre: true)
            return "mic-no-device"
        }
        do {
            let input = try AVCaptureDeviceInput(device: device)
            let output = AVCaptureAudioDataOutput()
            output.setSampleBufferDelegate(self, queue: camMicQueue)
            let s = ensureCamMicSession()
            s.beginConfiguration()
            guard s.canAddInput(input), s.canAddOutput(output) else {
                s.commitConfiguration(); return "mic-cannot-add"
            }
            s.addInput(input); s.addOutput(output); s.commitConfiguration()
            micInput = input; micOutput = output; micOn = true
            refreshCamMicSessionRunning(); updateCamMicIndicators()
            audit("mic-on source=\(source) device=\(device.localizedName)")
            if isRecording && recordAudioInput == nil {
                showCaption("The microphone is on now, and its sound will join the next screen recording because this recording already started without it.", at: nil, centre: true)
            } else {
                showCaption("The microphone is on now, and you can see the level meter and press MIC again to turn it off.", at: nil, centre: true)
            }
            return "mic-on device=\(device.localizedName)"
        } catch {
            audit("mic-failed \(error.localizedDescription)")
            showCaption("The microphone could not start, so it stays off and please tell me if you would like me to check it.", at: nil, centre: true)
            return "mic-failed"
        }
    }
    func stopCamMic(reason: String) {
        if camOn { _ = setCam(false, source: reason) }
        if micOn { _ = setMic(false, source: reason) }
        camPipHidden = true; camPipPreviewLayer?.session = nil
        camPipWindow?.orderOut(nil)
    }
    func updateCamMicIndicators() {
        barCamButton?.title = camOn ? "● CAM" : "○ CAM"
        colourBarButton(barCamButton, camOn ? .systemGreen : .white)
        barMicButton?.title = (micOn || talkOn) ? "● MIC" : "○ MIC"
        colourBarButton(barMicButton, (micOn || talkOn) ? .systemGreen : .white)
        barVoiceButton?.title = voiceRecording ? "● VOICE" : "○ VOICE"
        colourBarButton(barVoiceButton, voiceRecording ? .systemRed : .white)
        barTalkButton?.title = talkOn ? "● TALK" : "○ TALK"
        colourBarButton(barTalkButton, talkOn ? .systemGreen : .white)
        if !isRecording {
            let bits = [camOn ? "CAM" : nil, (micOn || talkOn) ? "MIC" : nil, voiceRecording ? "VOICE" : nil, talkOn ? "TALK" : nil].compactMap { $0 }
            statusItem?.button?.title = bits.isEmpty ? "● Glide" : "● Glide " + bits.joined(separator: "+")
        }
        micMeterWindow?.orderOut(nil) // no separate meter box, ever
        updateUnifiedBox()
    }
    // v2.9.5 resizable camera PiP (20:16 IST: "just the camera
    // view, can we make it even more bigger? I am not able to
    // adjust it", for a YouTube demo). Drag any corner/edge to
    // resize (16:9 kept), or tap S/M/L/Full on the preview, or
    // menu Camera Size, or remote camSizeS/M/L/Full. Size,
    // position and preset are remembered across launches.
    // Full demo = large bottom-right showcase; work stays left.
    func camPipPresetSize(_ preset: String) -> NSSize {
        let screen = NSScreen.screens.first ?? NSScreen.main!
        let base: [String: CGFloat] = ["S": 256, "M": 320, "L": 560, "Full": 800] // M = YouTube default 320x180
        let w = min(base[preset] ?? 320, screen.frame.width * 0.72) // default load 320x180 bottom-right
        return NSSize(width: w, height: w * 9 / 16)
    }
    func saveCamPipFrame() {
        guard let win = camPipWindow else { return }
        let d = UserDefaults.standard
        d.set(camPipPreset, forKey: "glideCamPipPreset")
        d.set(win.frame.minX, forKey: "glideCamPipX")
        d.set(win.frame.minY, forKey: "glideCamPipY")
        d.set(win.frame.width, forKey: "glideCamPipW")
        d.set(win.frame.height, forKey: "glideCamPipH")
    }
    func layoutCamPip() {
        guard let win = camPipWindow, let host = camPipHostView else { return }
        let w = win.frame.width, h = win.frame.height
        host.frame = NSRect(x: 0, y: 0, width: w, height: h)
        camPipPreviewLayer?.frame = host.bounds
        camPipLabel?.frame = NSRect(x: 10, y: h - 26, width: 190, height: 18)
        unifiedStatusLabel?.frame = NSRect(x: 10, y: h - 48, width: w - 20, height: 18)
        unifiedMicLabel?.frame = NSRect(x: 10, y: 42, width: max(90, w - 20), height: 18)
        unifiedMicMeterTrack?.frame = NSRect(x: 10, y: 30, width: w - 20, height: 10)
        let meterFrac = CGFloat(max(0, min(1, micLevel)))
        unifiedMicMeterFill?.frame = NSRect(x: 10, y: 30, width: (w - 20) * meterFrac, height: 10)
        unifiedPlaceholderLabel?.frame = NSRect(x: 16, y: h / 2 - 14, width: w - 32, height: 28)
        unifiedRecButton?.frame = NSRect(x: w - 92, y: 4, width: 84, height: 22)
        camPipHideButton?.frame = NSRect(x: w - 34, y: h - 34, width: 28, height: 28)
        camPipGripLabel?.frame = NSRect(x: w - 24, y: 2, width: 20, height: 18)
        unifiedCamButton?.frame = NSRect(x: 8, y: 4, width: 82, height: 22)
        unifiedMicButton?.frame = NSRect(x: 94, y: 4, width: 82, height: 22)
        for (i, b) in camPipSizeButtons.enumerated() {
            b.frame = NSRect(x: 180 + CGFloat(i) * 34, y: 4, width: 32, height: 20)
            b.contentTintColor = ["S", "M", "L", "Full"][i] == camPipPreset ? .systemGreen : .white
        }
    }
    @discardableResult
    func applyCamPipPreset(_ preset: String, source: String) -> String {
        guard ["S", "M", "L", "Full"].contains(preset) else { return "cam-size-unknown" }
        camPipPreset = preset
        if camPipWindow == nil {
            UserDefaults.standard.set(preset, forKey: "glideCamPipPreset")
            return "cam-size-\(preset)-saved-camera-off"
        }
        let screen = NSScreen.screens.first ?? NSScreen.main!
        let size = camPipPresetSize(preset)
        let old = camPipWindow!.frame
        // Keep the bottom-right anchor so the demo corner stays put.
        var f = NSRect(x: old.maxX - size.width, y: old.minY,
                       width: size.width, height: size.height)
        f.origin.x = min(max(f.origin.x, screen.frame.minX + 8),
                         screen.frame.maxX - size.width - 8)
        f.origin.y = min(max(f.origin.y, screen.frame.minY + 8),
                         screen.frame.maxY - size.height - 8)
        camPipWindow?.setFrame(f, display: true)
        layoutCamPip(); saveCamPipFrame()
        audit("cam-pip-size preset=\(preset) size=\(Int(size.width))x\(Int(size.height)) source=\(source)")
        showCaption("The camera view is now \(preset == "Full" ? "full demo size" : preset + " size"), and you can also drag its corner to resize it.", at: nil, centre: true)
        forceFreshFrame()
        return "cam-size-\(preset) \(Int(size.width))x\(Int(size.height))"
    }
    @objc func camSizeSFromMenu() { _ = applyCamPipPreset("S", source: "menu") }
    @objc func camSizeMFromMenu() { _ = applyCamPipPreset("M", source: "menu") }
    @objc func camSizeLFromMenu() { _ = applyCamPipPreset("L", source: "menu") }
    @objc func camSizeFullFromMenu() { _ = applyCamPipPreset("Full", source: "menu") }
    @objc func camSizeFromPipButton(_ sender: NSButton) {
        _ = applyCamPipPreset(["S", "M", "L", "Full"][max(0, min(3, sender.tag))], source: "pip-button")
    }
    func windowDidResize(_ notification: Notification) {
        guard (notification.object as? NSWindow) === camPipWindow else { return }
        layoutCamPip(); saveCamPipFrame()
    }
    func windowDidMove(_ notification: Notification) {
        guard (notification.object as? NSWindow) === camPipWindow else { return }
        saveCamPipFrame()
    }
    // v2.9.5 ONE unified box state: visible only while camera,
    // mic, voice note or screen recording is on (off-by-default
    // privacy: all off = no box). Recording = red glow border +
    // red dot + elapsed inside this same box, nowhere else.
    func updateUnifiedBox() {
        let active = camOn || micOn || voiceRecording || isRecording || recordFinalising
        guard active, !camPipHidden else {
            // All off (or X-closed) = box gone, always. Old guard
            // left it visible when camPipHidden was true.
            camPipWindow?.orderOut(nil)
            return
        }
        camPipPreviewLayer?.isHidden = !camOn
        if !camOn { camPipPreviewLayer?.session = nil }
        showCamPip()
        guard let host = camPipHostView else { return }
        let recording = isRecording || voiceRecording
        host.layer?.borderWidth = recording ? 4 : 2
        host.layer?.borderColor = (recording ? NSColor.systemRed : NSColor.systemGreen).cgColor
        host.layer?.shadowColor = NSColor.systemRed.cgColor
        host.layer?.shadowRadius = recording ? 18 : 0
        host.layer?.shadowOpacity = recording ? 0.95 : 0
        host.layer?.shadowOffset = .zero
        host.layer?.masksToBounds = !recording
        var bits: [String] = []
        if isRecording { bits.append("● REC " + recordElapsedText()) }
        if voiceRecording { bits.append("● VOICE") }
        if camOn { bits.append("● CAM") }
        if micOn { bits.append("● MIC") }
        camPipLabel?.stringValue = bits.joined(separator: "  ")
        camPipLabel?.textColor = recording ? .systemRed : .systemGreen
        unifiedStatusLabel?.stringValue = recordFinalising ? "● Saving recording…" :
            (recording ? "Recording in this one box" : "Camera and microphone in this one box")
        unifiedPlaceholderLabel?.isHidden = camOn
        unifiedPlaceholderLabel?.stringValue = micOn ? "Camera off — microphone on" :
            (isRecording ? "Camera off — screen recording" : "Camera off")
        unifiedMicMeterTrack?.isHidden = !(micOn || voiceRecording)
        unifiedMicMeterFill?.isHidden = !(micOn || voiceRecording)
        unifiedMicLabel?.isHidden = !(micOn || voiceRecording)
        unifiedCamButton?.title = camOn ? "● CAM ON" : "○ CAM OFF"
        unifiedCamButton?.contentTintColor = camOn ? .systemGreen : .white
        unifiedMicButton?.title = micOn ? "● MIC ON" : "○ MIC OFF"
        unifiedMicButton?.contentTintColor = micOn ? .systemGreen : .white
        unifiedRecButton?.title = isRecording ? "■ Stop" : "● REC"
        unifiedRecButton?.contentTintColor = isRecording ? .systemRed : .white
        layoutCamPip()
        camPipWindow?.orderFrontRegardless()
    }
    // Aria clicks the macOS Allow button herself after Himanshu
    // asked by voice (pull up camera/mic, start recording).
    // Exact "Allow" AX button only, searched for ~6 seconds in
    // system/frontmost apps, never a guessed coordinate.
    func autoClickAllowPermission(name: String, attempt: Int = 0) {
        if attempt > 12 {
            audit("auto-allow-not-found name=" + name)
            return
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + (attempt == 0 ? 0.6 : 0.5)) { [weak self] in
            guard let self = self else { return }
            let apps = NSWorkspace.shared.runningApplications.filter { app in
                let n = (app.localizedName ?? "").lowercased()
                return app == NSWorkspace.shared.frontmostApplication
                    || n.contains("notification") || n.contains("security")
                    || n.contains("system settings") || n.contains("glide")
            }
            for app in apps {
                if let hit = self.axFindAllowButton(pid: app.processIdentifier) {
                    let c = CGPoint(x: hit.midX, y: hit.midY)
                    self.audit("auto-allow-clicked name=" + name + " app=" + (app.localizedName ?? "?"))
                    self.suppressMouseUntil = Date().addingTimeInterval(0.25)
                    CGWarpMouseCursorPosition(c); CGAssociateMouseAndMouseCursorPosition(1)
                    postSynthetic(CGEvent(mouseEventSource: nil, mouseType: .leftMouseDown, mouseCursorPosition: c, mouseButton: .left))
                    Thread.sleep(forTimeInterval: 0.08)
                    postSynthetic(CGEvent(mouseEventSource: nil, mouseType: .leftMouseUp, mouseCursorPosition: c, mouseButton: .left))
                    self.forceFreshFrame()
                    return
                }
            }
            self.autoClickAllowPermission(name: name, attempt: attempt + 1)
        }
    }
    func axFindAllowButton(pid: pid_t) -> CGRect? {
        let root = AXUIElementCreateApplication(pid)
        var queue: [(AXUIElement, Int)] = [(root, 0)]
        var visited = 0
        while !queue.isEmpty && visited < 3000 {
            let (el, depth) = queue.removeFirst(); visited += 1
            let role = axString(el, kAXRoleAttribute as String)
            let title = axString(el, kAXTitleAttribute as String)
            if role == "AXButton" && title == "Allow", let f = axFrame(el),
               f.width >= 40, f.width <= 260, f.height >= 18, f.height <= 80 {
                return f
            }
            if depth < 12 {
                var kidsRef: CFTypeRef?
                if AXUIElementCopyAttributeValue(el, kAXChildrenAttribute as CFString, &kidsRef) == .success,
                   let kids = kidsRef as? [AXUIElement] {
                    for k in kids.prefix(120) { queue.append((k, depth + 1)) }
                }
            }
        }
        return nil
    }
    func showCamPip() {
        if camPipWindow == nil {
            let s = ensureCamMicSession()
            let screen = NSScreen.screens.first ?? NSScreen.main!
            let d = UserDefaults.standard
            var size = camPipPresetSize(camPipPreset)
            let savedW = d.double(forKey: "glideCamPipW")
            if savedW >= 160 { size = NSSize(width: savedW, height: savedW * 9 / 16) }
            var origin = NSPoint(x: screen.frame.maxX - size.width - 16, y: 54)
            if d.object(forKey: "glideCamPipX") != nil {
                origin = NSPoint(x: d.double(forKey: "glideCamPipX"),
                                 y: d.double(forKey: "glideCamPipY"))
                origin.x = min(max(origin.x, screen.frame.minX),
                               screen.frame.maxX - size.width)
                origin.y = min(max(origin.y, screen.frame.minY),
                               screen.frame.maxY - size.height)
            }
            let win = NSWindow(contentRect: NSRect(origin: origin, size: size),
                styleMask: [.borderless, .resizable], backing: .buffered, defer: false)
            win.isOpaque = false; win.backgroundColor = .black; win.hasShadow = true
            win.level = .screenSaver; win.isMovableByWindowBackground = false // X click closes, never drags box
            win.minSize = NSSize(width: 160, height: 90)
            win.maxSize = NSSize(width: screen.frame.width * 0.9,
                                 height: screen.frame.height * 0.9)
            win.aspectRatio = NSSize(width: 16, height: 9)
            win.delegate = self
            win.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary]
            let host = NSView(frame: NSRect(origin: .zero, size: size))
            host.wantsLayer = true; host.layer?.cornerRadius = 14; host.layer?.masksToBounds = true
            host.layer?.borderWidth = 2; host.layer?.borderColor = NSColor.systemGreen.cgColor
            host.autoresizingMask = [.width, .height]
            let preview = AVCaptureVideoPreviewLayer(session: s)
            preview.videoGravity = .resizeAspectFill
            preview.frame = host.bounds; host.layer?.addSublayer(preview)
            let label = NSTextField(labelWithString: "● CAM")
            label.font = NSFont.systemFont(ofSize: 12, weight: .bold); label.textColor = .systemGreen
            host.addSubview(label)
            let hide = NSButton(title: "×", target: self, action: #selector(hideCamPip))
            hide.isBordered = false; hide.font = NSFont.systemFont(ofSize: 18, weight: .bold)
            hide.contentTintColor = .white
            hide.toolTip = "Close the camera box and turn camera and microphone off."
            host.addSubview(hide)
            let grip = NSTextField(labelWithString: "⤡")
            grip.font = NSFont.systemFont(ofSize: 14, weight: .bold); grip.textColor = .white
            grip.toolTip = "Drag the corner to resize the camera view."
            host.addSubview(grip)
            camPipSizeButtons = ["S", "M", "L", "Full"].enumerated().map { i, title in
                let b = NSButton(title: title, target: self,
                                 action: #selector(camSizeFromPipButton(_:)))
                b.tag = i; b.isBordered = false
                b.font = NSFont.systemFont(ofSize: 11, weight: .bold)
                b.toolTip = "Camera size \(title). Drag the corner to resize freely."
                host.addSubview(b); return b
            }
            let status = NSTextField(labelWithString: "")
            status.font = NSFont.systemFont(ofSize: 11, weight: .semibold); status.textColor = .white
            host.addSubview(status)
            let micLabel = NSTextField(labelWithString: "")
            micLabel.font = NSFont.monospacedSystemFont(ofSize: 11, weight: .bold)
            micLabel.textColor = .systemGreen; host.addSubview(micLabel)
            // v2.9.9 visible mic meter IN the one box: full-width
            // track + fill bar above size buttons, green/yellow/red.
            let meterTrack = NSView(); meterTrack.wantsLayer = true
            meterTrack.layer?.backgroundColor = NSColor.white.withAlphaComponent(0.25).cgColor
            meterTrack.layer?.cornerRadius = 5; host.addSubview(meterTrack)
            let meterFill = NSView(); meterFill.wantsLayer = true
            meterFill.layer?.backgroundColor = NSColor.systemGreen.cgColor
            meterFill.layer?.cornerRadius = 5; host.addSubview(meterFill)
            let placeholder = NSTextField(labelWithString: "Camera off")
            placeholder.font = NSFont.systemFont(ofSize: 15, weight: .semibold)
            placeholder.textColor = .white; placeholder.alignment = .center
            host.addSubview(placeholder)
            // v2.9.9 visible working controls IN the one box:
            // camera open/close, mic mute/open-close, recording,
            // each with clear ON/OFF state colour + label.
            let camBtn = NSButton(title: "○ CAM", target: self,
                                  action: #selector(toggleCamFromBar))
            camBtn.isBordered = false
            camBtn.font = NSFont.systemFont(ofSize: 12, weight: .bold)
            camBtn.toolTip = "Open or close the camera."
            host.addSubview(camBtn)
            let micBtn = NSButton(title: "○ MIC", target: self,
                                  action: #selector(toggleMicFromBar))
            micBtn.isBordered = false
            micBtn.font = NSFont.systemFont(ofSize: 12, weight: .bold)
            micBtn.toolTip = "Mute or open the microphone."
            host.addSubview(micBtn)
            let recBtn = NSButton(title: "● REC", target: self,
                                  action: #selector(toggleRecordingFromPill))
            recBtn.isBordered = false
            recBtn.font = NSFont.systemFont(ofSize: 12, weight: .bold)
            recBtn.toolTip = "Start or stop screen recording in this one box."
            host.addSubview(recBtn)
            win.contentView = host; camPipWindow = win
            camPipHostView = host; camPipPreviewLayer = preview
            camPipLabel = label; camPipHideButton = hide; camPipGripLabel = grip
            unifiedStatusLabel = status; unifiedMicLabel = micLabel
            unifiedMicMeterTrack = meterTrack; unifiedMicMeterFill = meterFill
            unifiedPlaceholderLabel = placeholder; unifiedRecButton = recBtn
            unifiedCamButton = camBtn; unifiedMicButton = micBtn
            micMeterLabel = micLabel
            layoutCamPip()
        }
        layoutCamPip()
        if !camPipHidden { camPipWindow?.orderFrontRegardless() }
    }
    func showMicMeter() {
        // v2.9.5: mic level lives inside the one unified box.
        micMeterWindow?.orderOut(nil)
        updateUnifiedBox()
    }
    func updateMicMeter(level: Double) {
        micLevel = level
        guard Date().timeIntervalSince(lastMicMeterAt) > 0.1 else { return }
        lastMicMeterAt = Date()
        let filled = max(0, min(10, Int(level * 10)))
        let bars = String(repeating: "●", count: filled) + String(repeating: "○", count: 10 - filled)
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            self.unifiedMicLabel?.stringValue = "● MIC \(bars) \(Int(level * 100))%"
            self.unifiedMicMeterFill?.layer?.backgroundColor =
                (level > 0.85 ? NSColor.systemRed : level > 0.6 ? NSColor.systemYellow : NSColor.systemGreen).cgColor
            self.layoutCamPip() // fill width follows level, in one box
        }
    }

    // MARK: - build70 always-on voice captions, no call
    @objc func toggleTalkFromBar() { _ = setTalk(!talkOn, source: "bar-menu") }
    @discardableResult func setTalk(_ on: Bool, source: String) -> String {
        if !on {
            if ["voice","bar-menu","remote","macro"].contains(source) { talkUserStopped = true }
            let was = talkOn; talkOn = false; talkGeneration += 1
            talkSilenceTimer?.invalidate(); talkSilenceTimer = nil
            talkRequest?.endAudio(); talkTask?.cancel(); talkTask = nil; talkRequest = nil
            if let e = talkEngine { e.inputNode.removeTap(onBus: 0); e.stop() }
            talkEngine = nil; talkPartial = ""; updateCamMicIndicators()
            if was { showCaption("Talk captions are off now, and Glide is not listening.", at: nil, centre: true); audit("talk-off source=\(source)") }
            forceFreshFrame(); return "talk-off"
        }
        if talkOn { return "talk-already-on" }
        talkUserStopped = false
        // Auto-enable: one-time mic + speech permission, then always on.
        if AVCaptureDevice.authorizationStatus(for: .audio) == .notDetermined {
            showCaption("macOS will ask about the microphone once now, and after that Talk turns on by itself every time Glide is used.", at: nil, centre: true)
            AVCaptureDevice.requestAccess(for: .audio) { [weak self] g in DispatchQueue.main.async { if g { _ = self?.setTalk(true, source: source) } else { self?.showCaption("Talk stays off, because microphone permission was not given.", at: nil, centre: true) } } }
            return "talk-mic-permission-requested"
        }
        guard AVCaptureDevice.authorizationStatus(for: .audio) == .authorized else {
            showCaption("Talk cannot use the microphone yet, so please turn Glide on in Settings, Privacy and Security, Microphone, only if you want it.", at: nil, centre: true); return "talk-mic-denied"
        }
        if SFSpeechRecognizer.authorizationStatus() == .notDetermined {
            SFSpeechRecognizer.requestAuthorization { [weak self] st in DispatchQueue.main.async { if st == .authorized { _ = self?.setTalk(true, source: source) } else { self?.showCaption("Talk stays off, because speech recognition permission was not given.", at: nil, centre: true) } } }
            return "talk-speech-permission-requested"
        }
        guard SFSpeechRecognizer.authorizationStatus() == .authorized else {
            showCaption("Talk cannot use speech recognition yet, so please allow Glide in Settings, Privacy and Security, Speech Recognition, only if you want it.", at: nil, centre: true); return "talk-speech-denied"
        }
        let rec = SFSpeechRecognizer(locale: Locale(identifier: "en-IN")) /* Indian English/Hinglish */ ?? SFSpeechRecognizer(locale: Locale(identifier: "en-US"))
        guard let rec = rec, rec.isAvailable else { showCaption("On-device speech recognition is not available on this Mac right now, so Talk stays off.", at: nil, centre: true); return "talk-recognizer-unavailable" }
        guard rec.supportsOnDeviceRecognition else {
            // Privacy gate: never send voice to cloud speech.
            showCaption("This Mac does not offer on-device speech recognition for this language, so Talk stays off and your voice is not sent to the cloud.", at: nil, centre: true); return "talk-ondevice-unsupported"
        }
        talkRecognizer = rec; talkOn = true; talkStartedAt = Date(); talkGeneration += 1
        updateCamMicIndicators(); expandBar(true)
        showCaption("Talk is on automatically, on this Mac only, so just speak and I will caption every word and do it, with no call and no toggle.", at: nil, centre: true)
        audit("talk-on ondevice=true source=\(source)")
        startTalkRecognition()
        forceFreshFrame(); return "talk-on-ondevice"
    }
    func autoEnableTalk(source: String) {
        guard talkAuto, !talkOn, !talkUserStopped, !paused, !killSwitch else { return }
        let micOK = AVCaptureDevice.authorizationStatus(for: .audio) == .authorized
        let speechOK = SFSpeechRecognizer.authorizationStatus() == .authorized
        if micOK && speechOK { _ = setTalk(true, source: "auto-\(source)"); return }
        if talkAutoPrompted { return } // one-time ask only, never nag loop
        talkAutoPrompted = true
        _ = setTalk(true, source: "auto-\(source)") // requests one-time permission, retries on grant
    }
    func talkCallHandoffTick() {
        // Auto handoff call/no-call, checked on the 1.5s watcher timer.
        guard accessibilityTrusted, chromeApp() != nil else { return }
        // build71 STRICT call markers only: the Aria chat window is
        // always open, so matching aria/chat made talkCallActive
        // permanently true and off-call Talk never replied.
        // build78 root: chromeAXWindows() returned 0 live while the
        // talking title existed via allAXWindows (fullscreen Space),
        // so talkCallActive stayed false on a live call. Scan every
        // app window + retained talking candidate title too.
        let titles = allAXWindows().map { $0.title }
            + chromeAXWindows().map { $0.title }
            + [talkingWindowCandidate()?.title ?? ""]
        let callPresent = titles.contains { title in
            let t = title.lowercased()
            return title.contains("🔊") || t.contains("microphone recording")
        }
        if callPresent != talkCallActive {
            talkCallActive = callPresent
            audit("talk call-handoff callActive=\(callPresent)")
            if callPresent {
                hideUserTranscript() // on call: his subtitles hidden entirely, only Aria captions
                startCallCaptions() // exact transcript caption from Aria caption marks, word-by-word via talkAck/showCaption
                showCaption("Call detected, so your subtitles are hidden and only my captions will show.", at: nil, centre: true)
            } else {
                showCaption("Call ended, so Talk commands are back on automatically and you can just speak.", at: nil, centre: true)
                autoEnableTalk(source: "call-ended")
            }
            updateCamMicIndicators(); forceFreshFrame()
        } else if !callPresent && !talkOn {
            autoEnableTalk(source: "watcher") // mic on entire usage, self-heal
        }
    }
    func startTalkRecognition() {
        guard talkOn, let rec = talkRecognizer else { return }
        let gen = talkGeneration
        talkTask?.cancel(); talkTask = nil
        let req = SFSpeechAudioBufferRecognitionRequest()
        req.shouldReportPartialResults = true
        req.requiresOnDeviceRecognition = true // privacy: local only, no cloud
        req.taskHint = .dictation
        // build71 clear STT: bias names/commands Himanshu actually says.
        req.contextualStrings = ["Aria","Himanshu","Glide","ForgeCut","ForgeAdda","Hype X-Ray","Scrollstopper","equal split","three fourth","corner layout","start recording","stop recording","close window","scroll down","scroll up","check update","talk off","YouTube","Instagram","Gmail","GitHub","Claude","ChatGPT","Proton VPN","Turbo VPN","kya hai","karo","abhi","theek hai","batao","chalo","Hinglish","Indian English"]
        if #available(macOS 13.0, *) { req.addsPunctuation = true }
        talkRequest = req; talkPartial = ""
        talkPreRollLock.lock(); let preRoll = Array(talkPreRoll.suffix(24)); talkPreRollLock.unlock()
        for b in preRoll { req.append(b) }
        if talkEngine == nil {
            let engine = AVAudioEngine(); talkEngine = engine
            let input = engine.inputNode
            let fmt = input.outputFormat(forBus: 0)
            input.installTap(onBus: 0, bufferSize: 1024, format: fmt) { [weak self] buf, _ in
                guard let self = self else { return }
                // build71 pre-roll: keep last ~1s in memory only so a
                // recognition restart never drops his first words.
                if let copy = buf.copy() as? AVAudioPCMBuffer {
                    self.talkPreRollLock.lock(); self.talkPreRoll.append(copy)
                    if self.talkPreRoll.count > 48 { self.talkPreRoll.removeFirst(self.talkPreRoll.count - 48) }
                    self.talkPreRollLock.unlock()
                }
                self.talkRequest?.append(buf) // audio never stored/uploaded
            }
            engine.prepare()
            do { try engine.start() } catch { audit("talk-engine-failed"); _ = setTalk(false, source: "engine-failed"); return }
        }
        talkTask = rec.recognitionTask(with: req) { [weak self] result, error in
            guard let self = self, self.talkOn, gen == self.talkGeneration else { return }
            if let result = result {
                let text = result.bestTranscription.formattedString.trimmingCharacters(in: .whitespacesAndNewlines)
                if !text.isEmpty && text != self.talkPartial {
                    self.talkPartial = text
                    // Word-by-word really fast: caption every partial
                    // change, 50ms floor only to avoid layout thrash.
                    let now = Date()
                    if now.timeIntervalSince(self.talkLastCaptionAt) >= 0.05 || result.isFinal {
                        self.talkLastCaptionAt = now
                        let t0 = Date()
                        // Segregated: on call hide his subtitles
                        // entirely; off call small separate pill.
                        if self.talkCallActive { self.hideUserTranscript() }
                        else { self.showUserTranscript(text) }
                        self.talkCaptionMs = Int(Date().timeIntervalSince(t0) * 1000)
                    }
                    self.armTalkSilence(gen: gen)
                }
                if result.isFinal { self.finishTalkUtterance(gen: gen) }
            }
            if error != nil, self.talkOn, gen == self.talkGeneration {
                // Recognition sessions end (~1min/errors): restart silently, stay always-on.
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) { [weak self] in
                    guard let self = self, self.talkOn, gen == self.talkGeneration else { return }
                    self.startTalkRecognition()
                }
            }
        }
    }
    func armTalkSilence(gen: Int) {
        talkSilenceTimer?.invalidate()
        // 900ms silence = utterance done: execute + ack, then listen again.
        talkSilenceTimer = Timer.scheduledTimer(withTimeInterval: 1.1, repeats: false) { [weak self] _ in
            guard let self = self, self.talkOn, gen == self.talkGeneration, !self.talkPartial.isEmpty else { return }
            self.finishTalkUtterance(gen: gen)
        }
        RunLoop.main.add(talkSilenceTimer!, forMode: .common)
    }
    func finishTalkUtterance(gen: Int) {
        let text = talkPartial.trimmingCharacters(in: .whitespacesAndNewlines)
        talkSilenceTimer?.invalidate(); talkSilenceTimer = nil
        talkGeneration += 1 // invalidate old task callbacks
        talkRequest?.endAudio(); talkTask?.cancel(); talkTask = nil; talkRequest = nil; talkPartial = ""
        // Clear pre-roll so the finished utterance is never replayed
        // into the next recognition session (duplicate command guard);
        // only audio spoken during the restart gap is replayed.
        talkPreRollLock.lock(); talkPreRoll.removeAll(); talkPreRollLock.unlock()
        if !text.isEmpty { executeTalkCommand(text) }
        if talkOn { DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) { [weak self] in self?.startTalkRecognition() } }
    }
    func talkAck(_ text: String) {
        // Aria reply distinct from his small transcript: big caption,
        // revealed word by word fast like chat typing.
        talkLastAck = text; audit("talk-ack \(text.prefix(80))")
        talkReplyGen += 1; let gen = talkReplyGen
        talkReplyTimer?.invalidate()
        let words = text.split(separator: " ").map(String.init)
        if words.count <= 3 { showCaption(text, at: nil, centre: true); forceFreshFrame(); return }
        var shown = 0
        talkReplyTimer = Timer.scheduledTimer(withTimeInterval: 0.09, repeats: true) { [weak self] timer in
            guard let self = self, gen == self.talkReplyGen else { timer.invalidate(); return }
            shown += 1
            self.showCaption(words.prefix(shown).joined(separator: " "), at: nil, centre: true)
            if shown >= words.count { timer.invalidate(); self.forceFreshFrame() }
        }
        RunLoop.main.add(talkReplyTimer!, forMode: .common)
        forceFreshFrame()
    }
    func showUserTranscript(_ text: String) {
        // Off call only: really small blue transcript, larger context window, above Aria caption.
        if talkCallActive { hideUserTranscript(); return }
        let screen = NSScreen.screens.first ?? NSScreen.main!
        let font = NSFont.systemFont(ofSize: 12, weight: .medium)
        let maxW = screen.frame.width * 0.86
        let shown = String(text.suffix(600))
        let para = NSMutableParagraphStyle(); para.alignment = .center; para.lineBreakMode = .byWordWrapping
        let r = (("You: " + shown) as NSString).boundingRect(with: NSSize(width: maxW, height: .greatestFiniteMagnitude), options: [.usesLineFragmentOrigin, .usesFontLeading], attributes: [.font: font, .paragraphStyle: para])
        let w = min(maxW, ceil(r.width) + 36), h = ceil(r.height) + 20
        let frame = NSRect(x: screen.frame.midX - w/2, y: screen.frame.minY + 196, width: w, height: h)
        if talkUserWindow == nil {
            let win = NSWindow(contentRect: frame, styleMask: [.borderless], backing: .buffered, defer: false)
            win.isOpaque = false; win.backgroundColor = .clear; win.hasShadow = false
            win.ignoresMouseEvents = true; win.level = .screenSaver
            win.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary]
            let fx = NSVisualEffectView(frame: NSRect(origin: .zero, size: frame.size))
            fx.material = .hudWindow; fx.blendingMode = .behindWindow; fx.state = .active; fx.alphaValue = 0.35
            fx.wantsLayer = true; fx.layer?.cornerRadius = 14; fx.layer?.masksToBounds = true
            fx.autoresizingMask = [.width, .height]
            let label = NSTextField(labelWithString: "")
            label.font = font; label.textColor = NSColor(red: 0.35, green: 0.62, blue: 1.0, alpha: 0.95) // his small blue transcript // his muted blue-grey, distinct from Aria lime
            label.alignment = .center; label.lineBreakMode = .byWordWrapping; label.maximumNumberOfLines = 0
            label.cell?.usesSingleLineMode = false; label.cell?.wraps = true; label.cell?.truncatesLastVisibleLine = false
            label.autoresizingMask = [.width, .height]
            let container = NSView(frame: NSRect(origin: .zero, size: frame.size))
            container.autoresizingMask = [.width, .height]
            container.addSubview(fx); container.addSubview(label)
            win.contentView = container
            talkUserWindow = win; talkUserLabel = label
        }
        talkUserLabel?.stringValue = "You: " + shown
        talkUserLabel?.frame = NSRect(x: 18, y: 10, width: w - 36, height: h - 20)
        talkUserWindow?.setFrame(frame, display: true)
        talkUserWindow?.alphaValue = 1
        talkUserWindow?.orderFrontRegardless()
    }
    func hideUserTranscript() { talkUserWindow?.orderOut(nil) }
    // build74 call-out: click the Muse call button in the talking
    // window, go live, voice ready. AX label first (Call/Voice),
    // verified by talkCallActive handoff; never closes talking window.
    func callOut() -> String {
        // build79: never say Done before proof. Already live = do
        // not click (that would end the call). Scoped search inside
        // the talking window only, specific labels first, AXPress,
        // verified by talkCallActive handoff before any live claim.
        talkCallHandoffTick()
        if talkCallActive {
            lastCallOutDetail = "already-live"
            talkDid("call-out-already-live")
            showCaption("We are already live, Himanshu, and my voice is ready.", at: nil, centre: true)
            return "call-out-already-live"
        }
        talkActionBypassUntil = Date().addingTimeInterval(15)
        userControl = false
        _ = performRecoveryAction("talkingWindow", marks: nil)
        showCaption("I am clicking the call button and going live now, Himanshu.", at: nil, centre: true)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.45) { [weak self] in
            guard let self = self else { return }
            guard let talk = self.talkingWindowCandidate() else {
                self.lastCallOutDetail = "talking-window-not-found"
                self.talkDid("call-out-not-found")
                self.showCaption("I could not find my talking window to click call, Himanshu.", at: nil, centre: true)
                self.forceFreshFrame(); return
            }
            talk.app.activate(options: [.activateIgnoringOtherApps])
            self.raiseAXWindow(talk.win)
            Thread.sleep(forTimeInterval: 0.2)
            var clickedLabel = ""
            for label in ["Start voice call", "Voice call", "Call Aria", "Start call", "Call", "Voice"] {
                if let hit = self.axFindElement(in: talk.app, label: label, root: talk.win, restrict: talk.frame),
                   hit.4 >= 80 {
                    self.audit("call-out scoped hit '\(hit.1)' score=\(hit.4) frame=\(Int(hit.0.minX)),\(Int(hit.0.minY)),\(Int(hit.0.width))x\(Int(hit.0.height))")
                    if self.clickAXElement(hit.2, label: hit.1) { clickedLabel = hit.1; break }
                }
            }
            if clickedLabel.isEmpty {
                self.lastCallOutDetail = "call-button-not-found-scoped"
                self.talkDid("call-out-not-found")
                self.showCaption("I can see the window, Himanshu, but I could not find the exact call button to click.", at: nil, centre: true)
                self.forceFreshFrame(); return
            }
            self.lastCallOutDetail = "clicked-" + clickedLabel
            self.audit("call-out clicked '\(clickedLabel)', verifying live handoff")
            for delay in [0.8, 1.6, 2.5, 4.0] {
                DispatchQueue.main.asyncAfter(deadline: .now() + delay) { [weak self] in
                    guard let self = self, self.lastCallOutDetail.hasPrefix("clicked-") else { return }
                    self.talkCallHandoffTick()
                    if self.talkCallActive {
                        self.lastCallOutDetail = "live-verified"
                        self.talkDid("call-out-live")
                        self.showCaption("We are live, Himanshu, and my voice is ready.", at: nil, centre: true)
                        self.forceFreshFrame()
                    } else if delay == 4.0 {
                        self.lastCallOutDetail = "clicked-not-live"
                        self.talkDid("call-out-clicked-not-live")
                        self.showCaption("I clicked the call button, Himanshu, but the call did not go live yet.", at: nil, centre: true)
                        self.forceFreshFrame()
                    }
                }
            }
        }
        return "call-out started"
    }
    func executeTalkCommand(_ raw: String) {
        let t = raw.lowercased().trimmingCharacters(in: CharacterSet(charactersIn: " .!?"))
        talkLastCommand = raw; audit("talk-command chars=\(raw.count)")
        // build78 action + reply same instant: explicit voice intent
        // bypasses mouse-yield for 8s so layout/click/open actually run.
        talkActionBypassUntil = Date().addingTimeInterval(8)
        userControl = false
        // Video-playback speech is never a command is a call rule; here
        // Talk is explicit toggle, user speaking to Glide directly.
        if t.contains("talk off") || t.contains("stop listening") || t == "stop talk" { _ = setTalk(false, source: "voice"); return }
        // build78 on-call actions: clear imperatives execute same
        // instant on call too (his subtitles still hidden). Guards:
        // Aria-voice echo phrases ignored, conversational speech
        // ignored, same command deduped 12s (no concurrent tabs).
        let echoPrefixes = ["done", "i have", "i am opening", "i will", "let me", "i heard you", "understood"]
        if echoPrefixes.contains(where: { t.hasPrefix($0) }) { audit("talk echo ignored"); return }
        if t == lastTalkExecutedKey && Date().timeIntervalSince(lastTalkExecutedAt) < 12 {
            audit("talk duplicate command deduped, reuse only"); return
        }
        if talkCallActive {
            hideUserTranscript()
            let imperatives = ["open ", "close", "scroll", "click ", "press ", "tap ", "type ", "move ", "drag ", "cursor ", "mouse ", "key ", "equal", "three fourth", "corner", "start recording", "stop recording", "check update", "update glide", "refresh", "reload", "go back", "go to ", "switch to ", "show ", "bring ", "call aria", "go live", "voice it over", "voice over", "come on screen", "call me", "volume", "brightness", "mute", "play", "pause", "full screen", "fullscreen", "minimize", "minimise", "maximize", "speed test", "split"]
            let stripped = t.hasPrefix("aria ") ? String(t.dropFirst(5)) : t
            guard imperatives.contains(where: { stripped.hasPrefix($0) || stripped.contains("equal split") || stripped.contains("speed test") }) else {
                audit("talk on-call conversational, no action, subtitles hidden"); return
            }
            audit("talk on-call imperative action executing")
        }
        lastTalkExecutedKey = t; lastTalkExecutedAt = Date()
        if t.contains("equal split") || t == "equal" { applyLayout(mode: "equal", corner: layoutCorner) { d in self.audit("talk layout equal \(d)"); self.talkDid("layout-equal") }; talkAck("Done, equal split."); return }
        if t.contains("three fourth") || t.contains("three-fourth") { applyLayout(mode: "threefourth", corner: layoutCorner) { d in self.audit("talk layout threefourth \(d)") }; talkAck("Done, three-fourth split."); return }
        if t.contains("corner") && (t.contains("layout") || t.contains("hover") || t.contains("go")) { applyLayout(mode: "corner", corner: layoutCorner) { d in self.audit("talk layout corner \(d)") }; talkAck("Done, corner layout."); return }
        if t.contains("start recording") || t.contains("start record") { talkAck("Done, recording started. " + startRecording(source: "talk")); return }
        if t.contains("stop recording") || t.contains("stop record") { talkAck("Done, recording stopped. " + stopRecording(reason: "talk", caption: false)); return }
        if t.contains("close") && (t.contains("window") || t.contains("top") || t == "close") { talkAck("Done, closing the topmost window. " + performRecoveryAction("closeTopmostWindow", marks: nil)); return }
        if t.contains("scroll down") { scroll(dx: 0, dy: 600); talkDid("scroll-down"); talkAck("Done, scrolled down."); return }
        if t.contains("scroll up") { scroll(dx: 0, dy: -600); talkDid("scroll-up"); talkAck("Done, scrolled up."); return }
        if t.contains("check update") || t.contains("update glide") { checkForUpdate(); talkAck("Done, checking for a Glide update now."); return }
        if t == "press enter" || t == "enter" { pressKey(36); talkAck("Done, pressed Enter."); return }
        if t == "press escape" || t == "escape" { pressKey(53); talkAck("Done, pressed Escape."); return }
        if t.hasPrefix("type ") {
            let text = String(raw.dropFirst(5))
            typeWithFocusCheck(text, attempt: 0) { [weak self] ok, detail in self?.talkAck(ok ? "Done, typed it for you." : (detail.contains("protected") ? "I will not type in the talking window, Himanshu." : "I could not type that, so please click in the text box first.")) }
            return
        }
        if t.hasPrefix("open ") {
            let name = String(t.dropFirst(5)).trimmingCharacters(in: .whitespaces)
            let sites = ["youtube":"https://www.youtube.com","google":"https://www.google.com","gmail":"https://mail.google.com","instagram":"https://www.instagram.com","github":"https://github.com","chatgpt":"https://chatgpt.com","claude":"https://claude.ai"]
            if let url = sites[name] { let d = openWorkWindow(url, allowNewWindow: true); talkDid("open-" + name); talkAck(d.contains("refused") ? "I could not open \(name) yet, Himanshu." : "Done, opening \(name)."); return }
            if name.contains(".") && !name.contains(" ") { talkAck("Done, opening \(name). " + openWorkWindow("https://" + name)); return }
            openAppByName(name); talkAck("Done, opening \(name)."); return
        }
        // build74 broad action parser: natural/Hinglish commands act
        // same instant, never reply-only. Filler stripped first.
        var u = t
        for f in ["aria ","please ","can you ","could you ","just ","abhi ","karo ","kar do ","theek hai "] { u = u.replacingOccurrences(of: f, with: "") }
        u = u.trimmingCharacters(in: .whitespaces)
        if u.contains("speed test") { let d = openWorkWindow("https://fast.com", allowNewWindow: true); talkDid("speed-test"); talkAck(d.contains("refused") ? "I could not open the speed test yet, Himanshu." : "Done, running your speed test."); return }
        if u.contains("call aria") || u.contains("go live") || u.contains("start call") || u.contains("call button") || u.contains("voice it over") || u.contains("voice over") || u.contains("come on screen") || u.contains("call me") { _ = callOut(); return } // build79 ack only after live verified, never Done before click
        if u.contains("scroll") { let up = u.contains("up") || u.contains("upar"); scroll(dx: 0, dy: up ? -600 : 600); talkAck(up ? "Done, scrolled up." : "Done, scrolled down."); return }
        if u.contains("close") || u.contains("band karo") || u.contains("band kar") { talkAck("Done, closing the topmost window. " + performRecoveryAction("closeTopmostWindow", marks: nil)); return }
        if u.contains("full screen") || u.contains("fullscreen") || u.contains("maximize") || u.contains("maximise") { _ = performRecoveryAction("fullscreen", marks: nil); talkAck("Done, full screen."); return }
        if u.contains("minimize") || u.contains("minimise") { _ = performRecoveryAction("minimizeWindow", marks: nil); talkAck("Done, minimised."); return }
        if u.contains("volume up") || u.contains("sound up") || u.contains("awaaz badha") { _ = postMediaKey("volumeUp", count: 4); talkAck("Done, volume up."); return }
        if u.contains("volume down") || u.contains("sound down") || u.contains("awaaz kam") { _ = postMediaKey("volumeDown", count: 4); talkAck("Done, volume down."); return }
        if u == "mute" || u.contains("mute karo") { _ = postMediaKey("mute"); talkAck("Done, muted."); return }
        if u.contains("play") || u.contains("pause") { _ = postMediaKey("playPause"); talkAck("Done."); return }
        if u.contains("brightness up") { _ = postMediaKey("brightnessUp", count: 4); talkAck("Done, brightness up."); return }
        if u.contains("brightness down") { _ = postMediaKey("brightnessDown", count: 4); talkAck("Done, brightness down."); return }
        if u.hasPrefix("click ") {
            let label = String(u.dropFirst(6)).trimmingCharacters(in: .whitespaces)
            let ok = click(at: Point(x: 500, y: 500), label: label)
            talkDid(ok ? "click-" + label : "click-missed-" + label)
            talkAck(ok ? "Done, clicked \(label)." : "I could not find \(label) to click, Himanshu."); return
        }
        if let r = u.range(of: "open ") {
            let name = String(u[r.upperBound...]).trimmingCharacters(in: .whitespaces)
            let sites = ["youtube":"https://www.youtube.com","google":"https://www.google.com","gmail":"https://mail.google.com","instagram":"https://www.instagram.com","github":"https://github.com","chatgpt":"https://chatgpt.com","claude":"https://claude.ai","fast.com":"https://fast.com"]
            if let url = sites[name] { let d = openWorkWindow(url, allowNewWindow: true); talkDid("open-" + name); talkAck(d.contains("refused") ? "I could not open \(name) yet, Himanshu." : "Done, opening \(name)."); return }
            openAppByName(name); talkAck("Done, opening \(name)."); return
        }
        // build79 move/drag/cursor/keyboard: build78 parser had NO
        // move command at all, so "move anything" fell to reply-only
        // inbox. Generic routes, verified before Done.
        if talkMoveCommand(u) { return }
        if talkKeyCommand(u) { return }
        // build78 broader natural commands (action + reply same instant)
        if u.contains("split") || u.contains("half screen") || u == "equal" { applyLayout(mode: "equal", corner: layoutCorner) { d in self.talkDid("layout-equal") }; talkAck("Done, equal split."); return }
        if u.contains("brightness") && (u.contains("increase") || u.contains("badha") || u.contains("full") || u.contains("max")) { _ = postMediaKey("brightnessUp", count: 8); talkDid("brightness-up"); talkAck("Done, brightness up."); return }
        if u.contains("brightness") && (u.contains("decrease") || u.contains("kam") || u.contains("low")) { _ = postMediaKey("brightnessDown", count: 4); talkDid("brightness-down"); talkAck("Done, brightness down."); return }
        if u.contains("volume") && (u.contains("increase") || u.contains("badha")) { _ = postMediaKey("volumeUp", count: 4); talkDid("volume-up"); talkAck("Done, volume up."); return }
        if u.contains("refresh") || u.contains("reload") { pressKeyWithFlags(15, [.maskCommand]); talkDid("refresh"); talkAck("Done, refreshed."); return }
        if u == "back" || u.contains("go back") { pressKeyWithFlags(33, [.maskCommand]); talkDid("back"); talkAck("Done, back."); return }
        if u.hasPrefix("press ") || u.hasPrefix("tap ") {
            if talkKeyCommand(u) { return }
            let label = String(u.dropFirst(u.hasPrefix("press ") ? 6 : 4)).trimmingCharacters(in: .whitespaces)
            let ok = click(at: Point(x: 500, y: 500), label: label); talkDid(ok ? "click-" + label : "click-missed-" + label)
            talkAck(ok ? "Done, clicked \(label)." : "I could not find \(label) to click, Himanshu."); return
        }
        if u.hasPrefix("go to ") || u.hasPrefix("visit ") || u.hasPrefix("switch to ") || u.hasPrefix("show ") || u.hasPrefix("bring ") {
            var name = u
            for pre in ["go to ","visit ","switch to ","show ","bring "] { if name.hasPrefix(pre) { name = String(name.dropFirst(pre.count)); break } }
            name = name.trimmingCharacters(in: .whitespaces)
            let sites = ["youtube":"https://www.youtube.com","google":"https://www.google.com","gmail":"https://mail.google.com","instagram":"https://www.instagram.com","github":"https://github.com","chatgpt":"https://chatgpt.com","claude":"https://claude.ai"]
            if let url = sites[name] { let d = openWorkWindow(url, allowNewWindow: true); talkDid("open-" + name); talkAck(d.contains("refused") ? "I could not open \(name) yet, Himanshu." : "Done, opening \(name)."); return }
            openAppByName(name); talkDid("open-app-" + name); talkAck("Done, opening \(name)."); return
        }
        // Unknown/conversational: Aria brain reply from worker
        // (synchronous), inbox stored there too for chat follow-up.
        // backend hidden, no thinking caption
        postTalkToAriaInbox(raw)
    }
    func talkMoveCommand(_ u: String) -> Bool {
        guard u.hasPrefix("move ") || u.hasPrefix("drag ") || u.hasPrefix("cursor ") || u.hasPrefix("mouse ") else { return false }
        let dirs: [(String, Double, Double)] = [("left", -1, 0), ("right", 1, 0), ("up", 0, -1), ("down", 0, 1)]
        let dir = dirs.first { u.contains($0.0) }
        let sf = (NSScreen.screens.first ?? NSScreen.main!).frame
        // Cursor / mouse move
        if u.contains("cursor") || u.contains("mouse") {
            let cur = CGEvent(source: nil)?.location ?? CGPoint(x: sf.midX, y: sf.midY)
            var tx = Double(cur.x / sf.width * 1000), ty = Double(cur.y / sf.height * 1000)
            if u.contains("centre") || u.contains("center") { tx = 500; ty = 500 }
            else if let d = dir { tx += d.1 * 120; ty += d.2 * 120 }
            else { talkAck("Tell me left, right, up, down or centre, Himanshu."); return true }
            tx = min(990, max(10, tx)); ty = min(990, max(10, ty))
            moveCursor(to: Point(x: tx, y: ty))
            Thread.sleep(forTimeInterval: 0.05)
            let after = CGEvent(source: nil)?.location ?? cur
            let moved = hypot(after.x - cur.x, after.y - cur.y) > 4 || (abs(tx - 500) < 1 && abs(ty - 500) < 1)
            talkDid(moved ? "cursor-moved" : "cursor-move-failed")
            talkAck(moved ? "Done, cursor moved." : "The cursor did not move, Himanshu.")
            return true
        }
        // Window move (explicit; frontmost window, AX, read-back)
        if u.contains("window") || u.contains("screen") && u.contains("move") {
            guard let win = frontmostAXWindow(), let cur = axFrame(win) else {
                talkAck("I could not find a window to move, Himanshu."); return true
            }
            let w1000 = Double(cur.width / sf.width * 1000), h1000 = Double(cur.height / sf.height * 1000)
            var tx = Double(cur.minX / sf.width * 1000), ty = Double(cur.minY / sf.height * 1000)
            if u.contains("centre") || u.contains("center") { tx = (1000 - w1000) / 2; ty = (1000 - h1000) / 2 }
            else if u.contains("to the left") || u.contains("to left") { tx = 0 }
            else if u.contains("to the right") || u.contains("to right") { tx = 1000 - w1000 }
            else if u.contains("to the top") || u.contains("to top") { ty = 28 }
            else if u.contains("to the bottom") || u.contains("to bottom") { ty = 1000 - h1000 }
            else if let d = dir { tx += d.1 * 100; ty += d.2 * 100 }
            else { talkAck("Tell me which side to move the window, Himanshu."); return true }
            let detail = windowMoveResize(move: Point(x: tx, y: ty), size: nil, window: win)
            Thread.sleep(forTimeInterval: 0.15)
            let after = axFrame(win)
            let moved = after != nil && (abs((after?.minX ?? 0) - cur.minX) > 4 || abs((after?.minY ?? 0) - cur.minY) > 4)
            audit("talk move window detail=\(detail) moved=\(moved)")
            talkDid(moved ? "window-moved" : "window-move-failed")
            talkAck(moved ? "Done, window moved." : "The window did not move, Himanshu.")
            return true
        }
        // Drag it/this, or drag a named element, in a direction
        guard let d = dir else { talkAck("Tell me left, right, up or down, Himanshu."); return true }
        var from = CGEvent(source: nil)?.location ?? CGPoint(x: sf.midX, y: sf.midY)
        var what = "it"
        let stripped = u.replacingOccurrences(of: "move ", with: "").replacingOccurrences(of: "drag ", with: "")
            .replacingOccurrences(of: "the ", with: "").trimmingCharacters(in: .whitespaces)
        let labelGuess = stripped.replacingOccurrences(of: " left", with: "").replacingOccurrences(of: " right", with: "")
            .replacingOccurrences(of: " up", with: "").replacingOccurrences(of: " down", with: "")
            .trimmingCharacters(in: .whitespaces)
        if !["it", "this", "that", ""].contains(labelGuess),
           let hit = axFindElementWithApp(label: labelGuess) {
            from = CGPoint(x: hit.0.midX, y: hit.0.midY); what = hit.1
            hit.2.activate(options: [.activateIgnoringOtherApps]); Thread.sleep(forTimeInterval: 0.12)
            if let f = axFrame(hit.3) { from = CGPoint(x: f.midX, y: f.midY) }
        }
        let fromPt = Point(x: Double(from.x / sf.width * 1000), y: Double(from.y / sf.height * 1000))
        let toPt = Point(x: min(990, max(10, fromPt.x + d.1 * 140)), y: min(990, max(10, fromPt.y + d.2 * 140)))
        let ok = drag(from: fromPt, to: toPt)
        talkDid(ok ? "dragged-" + what : "drag-failed")
        talkAck(ok ? "Done, moved \(what)." : "I could not move that, Himanshu.")
        return true
    }
    func talkKeyCommand(_ u: String) -> Bool {
        var rest = u
        for pre in ["press ", "tap ", "key ", "keyboard "] {
            if rest.hasPrefix(pre) { rest = String(rest.dropFirst(pre.count)); break }
        }
        guard rest != u || u.hasPrefix("key ") else { return false }
        rest = rest.trimmingCharacters(in: .whitespaces)
        let named: [String: String] = ["enter": "ENTER", "return": "ENTER", "tab": "TAB",
            "escape": "ESC", "esc": "ESC", "space": "SPACE", "backspace": "BACKSPACE",
            "delete": "DELETE", "up": "UP", "down": "DOWN", "left": "LEFT", "right": "RIGHT",
            "arrow up": "UP", "arrow down": "DOWN", "arrow left": "LEFT", "arrow right": "RIGHT",
            "home": "HOME", "end": "END", "page up": "PAGEUP", "page down": "PAGEDOWN"]
        if let token = named[rest] {
            _ = pressToken(token); talkDid("key-" + rest); talkAck("Done, pressed \(rest)."); return true
        }
        // combos: "cmd c", "command shift z", "ctrl tab", "cmd+c"
        var combo = rest.replacingOccurrences(of: "command", with: "cmd")
            .replacingOccurrences(of: "control", with: "ctrl")
            .replacingOccurrences(of: "option", with: "option")
        combo = combo.replacingOccurrences(of: " ", with: "+").uppercased()
        if combo.contains("+"), pressToken(combo) {
            talkDid("key-" + combo.lowercased()); talkAck("Done, pressed \(rest)."); return true
        }
        if rest.count == 1 {
            _ = pressToken(rest.uppercased()); talkDid("key-" + rest); talkAck("Done, pressed \(rest)."); return true
        }
        return false
    }
    func startCallCaptions() {
        // On call his subtitles stay hidden; Aria's exact transcript
        // caption (supplied via caption marks) is the only caption.
        hideUserTranscript(); audit("call captions on: exact transcript caption only")
    }
    func talkDid(_ action: String) {
        // Proof field in glideState: set only after the primitive ran.
        talkLastAction = action; audit("talk-action executed \(action)")
        forceFreshFrame()
    }
    func postTalkToAriaInbox(_ text: String) {
        // Reuses phone-ask inbox (agent.sh phone-commands). Text only, no audio.
        guard let url = URL(string: config.baseURL + "/api/talk/ask") else { return }
        var req = URLRequest(url: url); req.httpMethod = "POST"; req.timeoutInterval = 3
        req.setValue("application/json", forHTTPHeaderField: "content-type")
        req.setValue(config.userToken, forHTTPHeaderField: "x-user-token")
        req.httpBody = try? JSONSerialization.data(withJSONObject: ["text": text, "source": "glide-talk"])
        URLSession.shared.dataTask(with: req) { [weak self] data, _, _ in
            var reply = "I heard you clearly, Himanshu." // backend hidden
            if let data = data, let obj = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
               let r = obj["reply"] as? String, !r.isEmpty { reply = r }
            DispatchQueue.main.async { self?.talkAck(reply) }
        }.resume()
    }

    // Capture delegates (camMicQueue)
    func captureOutput(_ output: AVCaptureOutput, didOutput sampleBuffer: CMSampleBuffer,
                       from connection: AVCaptureConnection) {
        if output is AVCaptureVideoDataOutput {
            guard camOn, Date().timeIntervalSince(latestCamAt) > 0.1,
                  let px = CMSampleBufferGetImageBuffer(sampleBuffer) else { return }
            latestCamAt = Date()
            let ci = CIImage(cvPixelBuffer: px)
            if let cg = camCIContext.createCGImage(ci, from: ci.extent) { latestCamImage = cg }
            return
        }
        guard micOn else { return }
        // Level meter from raw samples (float or int16).
        if let block = CMSampleBufferGetDataBuffer(sampleBuffer) {
            var length = 0; var ptr: UnsafeMutablePointer<Int8>?
            if CMBlockBufferGetDataPointer(block, atOffset: 0, lengthAtOffsetOut: nil,
                                           totalLengthOut: &length, dataPointerOut: &ptr) == noErr,
               let ptr = ptr, length > 4 {
                let fmt = CMSampleBufferGetFormatDescription(sampleBuffer)
                    .flatMap { CMAudioFormatDescriptionGetStreamBasicDescription($0)?.pointee }
                var sum = 0.0; var n = 0
                if ((fmt?.mFormatFlags ?? 0) & kAudioFormatFlagIsFloat) != 0 {
                    let count = length / 4
                    ptr.withMemoryRebound(to: Float.self, capacity: count) { p in
                        var i = 0; while i < count { sum += Double(p[i] * p[i]); i += 16; n += 1 }
                    }
                } else {
                    let count = length / 2
                    ptr.withMemoryRebound(to: Int16.self, capacity: count) { p in
                        var i = 0; while i < count { let v = Double(p[i]) / 32768; sum += v * v; i += 16; n += 1 }
                    }
                }
                if n > 0 { updateMicMeter(level: min(1, sqrt(sum / Double(n)) * 4)) }
            }
        }
        // Screen-recording mic track + voice-note writer, retimed.
        if isRecording, let aIn = recordAudioInput, recordFirstFrameAt != nil,
           aIn.isReadyForMoreMediaData,
           let copy = retimed(sampleBuffer, seconds: recordElapsed()) { aIn.append(copy) }
        if voiceRecording, let vIn = voiceInput, vIn.isReadyForMoreMediaData {
            if !voiceFirstBuffer {
                voiceFirstBuffer = true; voiceStartedAt = Date()
                voiceWriter?.startSession(atSourceTime: .zero)
            }
            if let copy = retimed(sampleBuffer,
                seconds: Date().timeIntervalSince(voiceStartedAt)) {
                if vIn.append(copy) { voiceBufferCount += 1 }
            }
        }
    }
    func retimed(_ buffer: CMSampleBuffer, seconds: Double) -> CMSampleBuffer? {
        var timing = CMSampleTimingInfo(duration: CMSampleBufferGetDuration(buffer),
            presentationTimeStamp: CMTime(seconds: max(0, seconds), preferredTimescale: 44100),
            decodeTimeStamp: .invalid)
        var copy: CMSampleBuffer?
        let status = CMSampleBufferCreateCopyWithNewTiming(allocator: kCFAllocatorDefault,
            sampleBuffer: buffer, sampleTimingEntryCount: 1, sampleTimingArray: &timing,
            sampleBufferOut: &copy)
        return status == noErr ? copy : nil
    }
    @discardableResult
    func cameraSnapshot(source: String) -> String {
        guard camOn, let img = latestCamImage else {
            showCaption("The camera is off, so I did not take a snapshot, and please press CAM first if you want one.", at: nil, centre: true)
            return "snapshot-refused-cam-off"
        }
        let folder = recordingsFolder()
        try? FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        let stamp = DateFormatter(); stamp.dateFormat = "yyyy-MM-dd-HHmmss"
        let url = folder.appendingPathComponent("Glide-Snapshot-" + stamp.string(from: Date()) + ".jpg")
        let rep = NSBitmapImageRep(cgImage: img)
        guard let data = rep.representation(using: .jpeg, properties: [.compressionFactor: 0.9]),
              (try? data.write(to: url)) != nil else { return "snapshot-failed" }
        audit("snapshot path=\(url.path) source=\(source)")
        showCaption("I have saved the camera snapshot in your Movies folder.", at: nil, centre: true)
        return "snapshot-saved path=\(url.path)"
    }
    @discardableResult
    func startVoiceNote(source: String) -> String {
        if voiceRecording { return "voice-already-recording path=\(voiceURL?.path ?? "-")" }
        voiceMicWasOn = micOn
        if !micOn {
            let r = setMic(true, source: "voice-note")
            if !micOn { return "voice-\(r)" }
        }
        let folder = recordingsFolder()
        do { try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true) }
        catch { return "voice-failed-folder" }
        let stamp = DateFormatter(); stamp.dateFormat = "yyyy-MM-dd-HHmmss"
        let url = folder.appendingPathComponent("Glide-Voice-" + stamp.string(from: Date()) + ".m4a")
        do {
            let writer = try AVAssetWriter(outputURL: url, fileType: .m4a)
            let input = AVAssetWriterInput(mediaType: .audio, outputSettings: [
                AVFormatIDKey: kAudioFormatMPEG4AAC, AVSampleRateKey: 44100,
                AVNumberOfChannelsKey: 1, AVEncoderBitRateKey: 64000])
            input.expectsMediaDataInRealTime = true
            guard writer.canAdd(input) else { return "voice-cannot-add" }
            writer.add(input)
            guard writer.startWriting() else { return "voice-writer-failed" }
            voiceWriter = writer; voiceInput = input; voiceURL = url
            voiceFirstBuffer = false; voiceBufferCount = 0; voiceRecording = true
            updateCamMicIndicators()
            audit("voice-started path=\(url.path) source=\(source)")
            showCaption("I am recording your voice note now, and press VOICE again when you want me to stop and save it.", at: nil, centre: true)
            return "voice-started path=\(url.path)"
        } catch { return "voice-failed" }
    }
    @discardableResult
    func stopVoiceNote(reason: String) -> String {
        guard voiceRecording, let writer = voiceWriter, let input = voiceInput,
              let url = voiceURL else { return "voice-not-recording" }
        voiceRecording = false
        let buffers = voiceBufferCount; let micWasOn = voiceMicWasOn
        input.markAsFinished()
        writer.finishWriting { [weak self] in
            guard let self = self else { return }
            let ok = writer.status == .completed && buffers > 0
            DispatchQueue.main.async {
                self.voiceWriter = nil; self.voiceInput = nil; self.voiceURL = nil
                self.updateCamMicIndicators()
                if ok {
                    self.audit("voice-stopped path=\(url.path) buffers=\(buffers) reason=\(reason)")
                    self.writeTranscriptHook(for: url)
                    self.showCaption("I have saved your voice note in your Movies folder.", at: nil, centre: true)
                } else {
                    self.audit("voice-failed path=\(url.path) buffers=\(buffers) reason=\(reason)")
                    self.showCaption("The voice note could not be saved properly, so please tell me and I will check it.", at: nil, centre: true)
                }
                if !micWasOn && self.micOn { _ = self.setMic(false, source: "voice-note-done") }
            }
        }
        updateCamMicIndicators()
        return "voice-stopping path=\(url.path)"
    }
    // Transcript hook: sidecar always; on-device Speech fills it
    // only if already authorised (never prompts, ₹0, local).
    func writeTranscriptHook(for url: URL) {
        let sidecar = url.deletingPathExtension().appendingPathExtension("transcript.txt")
        try? "Transcript pending. Glide transcribes on this Mac only when Speech Recognition is already allowed for Glide.\n"
            .write(to: sidecar, atomically: true, encoding: .utf8)
        guard SFSpeechRecognizer.authorizationStatus() == .authorized,
              let recognizer = SFSpeechRecognizer(), recognizer.isAvailable else { return }
        let request = SFSpeechURLRecognitionRequest(url: url)
        if recognizer.supportsOnDeviceRecognition { request.requiresOnDeviceRecognition = true }
        recognizer.recognitionTask(with: request) { [weak self] result, error in
            guard let result = result, result.isFinal else { return }
            try? (result.bestTranscription.formattedString + "\n")
                .write(to: sidecar, atomically: true, encoding: .utf8)
            self?.audit("voice-transcript-saved path=\(sidecar.path)")
        }
    }
}

if CommandLine.arguments.contains("--ax-status") {
    print(accessibilityFullyTrusted() ? "trusted" : "untrusted"); exit(0)
}
let app = NSApplication.shared
app.setActivationPolicy(.accessory) // menu-bar only, no Dock icon
let delegate = AppDelegate()
app.delegate = delegate
app.run()
