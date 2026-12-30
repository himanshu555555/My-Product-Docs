// Aria Overlay — native Mac helper (₹0, no dependencies)
// Skydive path (v9): this app captures the screen ITSELF — no browser tab.
//   macOS 12.3+ : ScreenCaptureKit stream (overlay window excluded)
//   older/fallback: CGWindowListCreateImage below the overlay window
// Downscaled JPEG (≤1280px) POSTed to /api/frame every ~400ms,
// single-flight, latest-wins. Worker keeps it in Durable Object memory.
// Plus: transparent always-on-top overlay (big yellow glass caption at
// Aria's exact point, circle highlight) + cursor move/click/type, only
// when a mark explicitly requests it AND config cursorMoveEnabled=true.
// Permissions requested on launch: Accessibility (cursor/click/type) and
// Screen Recording (capture). Config: ~/.aria-overlay.json
import Cocoa
import CoreGraphics
import ApplicationServices
import CoreMedia
import CoreVideo
import CoreImage
#if canImport(ScreenCaptureKit)
import ScreenCaptureKit
#endif

struct Config: Codable { var baseURL: String; var userToken: String; var cursorMoveEnabled: Bool; var captureEnabled: Bool? }
struct Point: Codable { var x: Double; var y: Double }
struct Box: Codable { var x: Double; var y: Double; var w: Double; var h: Double }
struct Note: Codable { var text: String; var x: Double?; var y: Double? }
struct Marks: Codable { var pointer: Point?; var highlight: Box?; var note: Note?; var caption: String?; var captionCentre: Bool?; var shape: String?; var moveCursor: Bool?; var click: Bool?; var typeText: String?; var capturePaused: Bool?; var requiresConfirm: Bool?; var at: String? }
struct MarksResponse: Codable { var marks: Marks? }

func loadConfig() -> Config {
    let path = FileManager.default.homeDirectoryForCurrentUser.appendingPathComponent(".aria-overlay.json")
    if let data = try? Data(contentsOf: path),
       let cfg = try? JSONDecoder().decode(Config.self, from: data) { return cfg }
    return Config(baseURL: "https://screen-share.scrollstopper-studios.workers.dev", userToken: "", cursorMoveEnabled: false, captureEnabled: true)
}


final class OverlayView: NSView {
    // Premium Skydive-style annotation layer: smooth-gliding pointer ring
    // + soft circle/box highlight. Caption lives in its own frosted-glass
    // window (real blur) so it can be dismissed with a click.
    var marks: Marks? { didSet { startGlide() } }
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
            if abs(d.x) > 0.4 || abs(d.y) > 0.4 { dispPointer = NSPoint(x: dispPointer!.x + d.x * 0.22, y: dispPointer!.y + d.y * 0.22); moving = true }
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
        guard let m = marks else { return }
        let W = bounds.width, H = bounds.height
        func px(_ v: Double) -> CGFloat { CGFloat(v) / 1000.0 * W }
        func py(_ v: Double) -> CGFloat { CGFloat(v) / 1000.0 * H }
        if let b = dispBox {
            var r = NSRect(x: px(Double(b.minX)), y: py(Double(b.minY)), width: px(Double(b.width)), height: py(Double(b.height)))
            let glow = NSShadow(); glow.shadowColor = NSColor.systemYellow.withAlphaComponent(0.55); glow.shadowBlurRadius = 18
            NSGraphicsContext.saveGraphicsState(); glow.set()
            if m.shape == "circle" {
                let maxW = min(W * 0.24, 320), maxH = min(H * 0.26, 220)
                let w = min(r.width, maxW), h = min(r.height, maxH)
                let cx = dispPointer.map { px(Double($0.x)) } ?? r.midX
                let cy = dispPointer.map { py(Double($0.y)) } ?? r.midY
                r = NSRect(x: cx - w / 2, y: cy - h / 2, width: w, height: h)
                NSColor.systemYellow.withAlphaComponent(0.10).setFill(); NSBezierPath(ovalIn: r).fill()
                NSColor.systemYellow.setStroke(); let p = NSBezierPath(ovalIn: r); p.lineWidth = 3.5; p.stroke()
            } else {
                NSColor.systemYellow.withAlphaComponent(0.10).setFill(); NSBezierPath(roundedRect: r, xRadius: 14, yRadius: 14).fill()
                NSColor.systemYellow.setStroke(); let p = NSBezierPath(roundedRect: r, xRadius: 14, yRadius: 14); p.lineWidth = 3.5; p.stroke()
            }
            NSGraphicsContext.restoreGraphicsState()
        }
        if let pt = dispPointer {
            let c = NSPoint(x: px(Double(pt.x)), y: py(Double(pt.y)))
            let glow = NSShadow(); glow.shadowColor = NSColor.systemRed.withAlphaComponent(0.7); glow.shadowBlurRadius = 14
            NSGraphicsContext.saveGraphicsState(); glow.set()
            NSColor.white.setStroke()
            let outer = NSBezierPath(ovalIn: NSRect(x: c.x - 17, y: c.y - 17, width: 34, height: 34)); outer.lineWidth = 5; outer.stroke()
            NSColor.systemRed.setStroke()
            let ring = NSBezierPath(ovalIn: NSRect(x: c.x - 17, y: c.y - 17, width: 34, height: 34)); ring.lineWidth = 3; ring.stroke()
            NSColor.systemRed.setFill(); NSBezierPath(ovalIn: NSRect(x: c.x - 5, y: c.y - 5, width: 10, height: 10)).fill()
            NSGraphicsContext.restoreGraphicsState()
        }
        if let n = m.note {
            let attrs: [NSAttributedString.Key: Any] = [.font: NSFont.boldSystemFont(ofSize: 20),
                .foregroundColor: NSColor.systemYellow,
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
            let scale = min(1.0, 1024.0 / Double(display.width))
            cfg.width = max(2, Int(Double(display.width) * scale))
            cfg.height = max(2, Int(Double(display.height) * scale))
            cfg.minimumFrameInterval = CMTime(value: 1, timescale: 5) // 200ms
            cfg.queueDepth = 3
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
#endif

final class AppDelegate: NSObject, NSApplicationDelegate, NSMenuDelegate {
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
    private var lastFrameSentAt = Date.distantPast
    private var lastFrameOKAt = Date.distantPast
    private var frameSeq = 0
    private var sckObject: AnyObject?   // SCKCapture on macOS 12.3+
    private var sckRunning = false
    // Skydive UX + security state
    var captionWindow: NSWindow?
    var captionLabel: NSTextField?
    var barWindow: NSWindow?
    var barStatus: NSTextField?
    var paused = false
    var lastUserMouseAt = Date.distantPast
    var suppressMouseUntil = Date.distantPast
    var lastEscAt = Date.distantPast
    var pendingAction: DispatchWorkItem?

    func applicationDidFinishLaunching(_ notification: Notification) {
        // Accessibility prompt: adds "Aria Overlay" to the Accessibility
        // list and shows the grant dialog (cursor/click/type need it).
        accessibilityTrusted = requestAccessibility(openSettings: false, source: "launch")
        // Screen Recording prompt: adds "Aria Overlay" to the Screen
        // Recording list (native capture needs it). No dialog once granted.
        screenRecordingGranted = CGPreflightScreenCaptureAccess()
        if !screenRecordingGranted { _ = CGRequestScreenCaptureAccess() }

        let screen = NSScreen.main ?? NSScreen.screens[0]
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
        statusItem.button?.title = "Aria"
        let menu = NSMenu(); menu.delegate = self; statusItem.menu = menu

        let t = Timer(timeInterval: 0.05, repeats: true) { [weak self] _ in self?.poll() }
        RunLoop.main.add(t, forMode: .common)
        connectWS()
        poll()
        startCapture()
        makeBar()
        installMonitors()
        audit("launch accessibility=\(accessibilityTrusted) screenRecording=\(screenRecordingGranted) bundle=\(Bundle.main.bundleIdentifier ?? "?") path=\(Bundle.main.bundlePath)")
        // Re-check trust every 2s: granting in Settings takes effect live,
        // no relaunch needed for cursor control. Log every change.
        let axTimer = Timer(timeInterval: 2, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            let now = AXIsProcessTrusted()
            if now != self.accessibilityTrusted {
                self.accessibilityTrusted = now
                self.audit("accessibility changed to \(now)")
                if now { self.showCaption("Cursor control ON ho gaya", at: nil, centre: true) }
            }
        }
        RunLoop.main.add(axTimer, forMode: .common)
        if !accessibilityTrusted {
            // Prompt alone can be missed/suppressed (ad-hoc signature
            // changes each build reset TCC prompt state). Open the exact
            // Settings pane so the toggle is in front of him.
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { [weak self] in
                self?.openAccessibilitySettings()
                self?.showCaption("Accessibility mein Aria Overlay ON karo", at: nil, centre: true)
            }
        }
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
        let screen = NSScreen.main ?? NSScreen.screens[0]
        let w: CGFloat = 430, h: CGFloat = 46
        let frame = NSRect(x: screen.frame.midX - w/2, y: screen.frame.maxY - h - 14, width: w, height: h)
        let win = NSWindow(contentRect: frame, styleMask: [.borderless], backing: .buffered, defer: false)
        win.isOpaque = false; win.backgroundColor = .clear; win.hasShadow = true
        win.level = .screenSaver
        win.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary]
        win.isMovableByWindowBackground = true
        let fx = NSVisualEffectView(frame: NSRect(origin: .zero, size: frame.size))
        fx.material = .hudWindow; fx.blendingMode = .behindWindow; fx.state = .active
        fx.wantsLayer = true; fx.layer?.cornerRadius = 23; fx.layer?.masksToBounds = true
        fx.layer?.borderWidth = 1; fx.layer?.borderColor = NSColor.white.withAlphaComponent(0.28).cgColor
        let orb = NSTextField(labelWithString: "●")
        orb.font = NSFont.systemFont(ofSize: 15, weight: .bold); orb.textColor = .systemGreen
        orb.frame = NSRect(x: 16, y: 13, width: 20, height: 20); fx.addSubview(orb)
        let status = NSTextField(labelWithString: "Aria · Live")
        status.font = NSFont.systemFont(ofSize: 14, weight: .semibold); status.textColor = .white
        status.frame = NSRect(x: 38, y: 13, width: 130, height: 20); fx.addSubview(status)
        barStatus = status
        func barButton(_ title: String, _ x: CGFloat, _ action: Selector) {
            let b = NSButton(title: title, target: self, action: action)
            b.bezelStyle = .rounded; b.font = NSFont.systemFont(ofSize: 12, weight: .semibold)
            b.frame = NSRect(x: x, y: 9, width: 76, height: 28); fx.addSubview(b)
        }
        barButton("Pause", 178, #selector(togglePause))
        barButton("Clear", 260, #selector(clearAnnotation))
        barButton("Stop", 342, #selector(stopAll))
        win.contentView = fx
        win.orderFrontRegardless()
        barWindow = win
    }

    @objc func togglePause() { setPaused(!paused, source: "bar") }
    @objc func clearAnnotation() {
        view.marks = nil; captionWindow?.orderOut(nil); pendingAction?.cancel()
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
        barStatus?.stringValue = value ? "Aria · Paused" : "Aria · Live"
        if value { view.marks = nil; captionWindow?.orderOut(nil); pendingAction?.cancel(); postClear() }
        audit("capture \(value ? "paused" : "resumed") via \(source)")
    }
    func postClear() {
        guard let url = URL(string: config.baseURL + "/api/clear") else { return }
        var req = URLRequest(url: url); req.httpMethod = "POST"
        req.setValue(config.userToken, forHTTPHeaderField: "x-user-token")
        URLSession.shared.dataTask(with: req).resume()
    }

    // MARK: - Takeover + Esc-twice stop (Skydive brakes)
    func installMonitors() {
        NSEvent.addGlobalMonitorForEvents(matching: [.mouseMoved, .leftMouseDragged]) { [weak self] _ in
            guard let self = self, Date() > self.suppressMouseUntil else { return }
            self.lastUserMouseAt = Date()   // your mouse wins
        }
        NSEvent.addGlobalMonitorForEvents(matching: [.keyDown]) { [weak self] ev in
            guard let self = self, ev.keyCode == 53 else { return } // Esc
            if Date().timeIntervalSince(self.lastEscAt) < 1.0 {
                self.audit("esc-twice stop")
                self.setPaused(true, source: "esc-twice")
            }
            self.lastEscAt = Date()
            self.pendingAction?.cancel()
        }
    }

    // MARK: - Frosted-glass caption pill (real blur, dismissible, glides)
    func showCaption(_ rawText: String?, at pt: Point?, centre: Bool) {
        // v1.6: pill hugs the words. Collapse stray whitespace (the old
        // fixed-height, single-line pill left a big empty gap in front of
        // the caption and truncated long sentences).
        let text = (rawText ?? "").split(whereSeparator: { $0.isWhitespace }).joined(separator: " ")
        guard !text.isEmpty, !paused else { captionWindow?.orderOut(nil); return }
        let screen = NSScreen.main ?? NSScreen.screens[0]
        // Symmetric padding: text is truly centred, close button sits in
        // the top-right padding zone, no leading empty space.
        let padX: CGFloat = 36, padY: CGFloat = 18
        let maxTextW = screen.frame.width * 0.70 - padX * 2
        var fontSize: CGFloat = 30
        var font = NSFont.systemFont(ofSize: fontSize, weight: .heavy)
        func measure() -> NSSize {
            let para = NSMutableParagraphStyle(); para.alignment = .center
            para.lineBreakMode = .byWordWrapping
            let r = (text as NSString).boundingRect(
                with: NSSize(width: maxTextW, height: .greatestFiniteMagnitude),
                options: [.usesLineFragmentOrigin, .usesFontLeading],
                attributes: [.font: font, .paragraphStyle: para])
            return NSSize(width: ceil(r.width), height: ceil(r.height))
        }
        var textSize = measure()
        // Shrink only until it fits in at most 3 lines.
        while textSize.height > fontSize * 1.25 * 3 && fontSize > 20 {
            fontSize -= 2; font = NSFont.systemFont(ofSize: fontSize, weight: .heavy)
            textSize = measure()
        }
        let w = textSize.width + padX * 2
        let h = textSize.height + padY * 2
        var cx = screen.frame.midX, cy = screen.frame.midY
        if !centre, let pt = pt {
            cx = screen.frame.minX + CGFloat(pt.x) / 1000 * screen.frame.width
            cy = screen.frame.maxY - CGFloat(pt.y) / 1000 * screen.frame.height + 84
        }
        cx = min(max(cx, screen.frame.minX + w/2 + 12), screen.frame.maxX - w/2 - 12)
        cy = min(max(cy, screen.frame.minY + h/2 + 12), screen.frame.maxY - h/2 - 70)
        let frame = NSRect(x: cx - w/2, y: cy - h/2, width: w, height: h)
        if captionWindow == nil {
            let win = NSWindow(contentRect: frame, styleMask: [.borderless], backing: .buffered, defer: false)
            win.isOpaque = false; win.backgroundColor = .clear; win.hasShadow = true
            win.level = .screenSaver
            win.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary]
            let fx = NSVisualEffectView(frame: NSRect(origin: .zero, size: frame.size))
            fx.material = .hudWindow; fx.blendingMode = .behindWindow; fx.state = .active
            fx.wantsLayer = true; fx.layer?.cornerRadius = min(33, frame.height / 2); fx.layer?.masksToBounds = true
            fx.layer?.borderWidth = 1.2; fx.layer?.borderColor = NSColor.white.withAlphaComponent(0.35).cgColor
            fx.autoresizingMask = [.width, .height]
            let label = NSTextField(labelWithString: text)
            label.font = font; label.textColor = NSColor.systemYellow
            label.alignment = .center; label.lineBreakMode = .byWordWrapping
            label.maximumNumberOfLines = 3
            label.cell?.wraps = true; label.cell?.isScrollable = false
            label.shadow = { let sh = NSShadow(); sh.shadowColor = NSColor.black.withAlphaComponent(0.65); sh.shadowBlurRadius = 6; sh.shadowOffset = NSSize(width: 0, height: -2); return sh }()
            label.frame = NSRect(x: padX, y: padY, width: textSize.width, height: textSize.height)
            fx.addSubview(label); captionLabel = label
            let close = NSButton(title: "×", target: self, action: #selector(clearAnnotation))
            close.bezelStyle = .circular; close.font = NSFont.systemFont(ofSize: 15, weight: .bold)
            close.frame = NSRect(x: frame.width - 42, y: frame.height - 34, width: 26, height: 26)
            close.autoresizingMask = [.minXMargin, .minYMargin]
            fx.addSubview(close)
            win.contentView = fx
            captionWindow = win
        }
        captionLabel?.stringValue = text
        captionLabel?.font = font
        captionLabel?.frame = NSRect(x: padX, y: padY, width: textSize.width, height: textSize.height)
        (captionWindow?.contentView as? NSVisualEffectView)?.layer?.cornerRadius = min(33, h / 2)
        if captionWindow!.isVisible {
            NSAnimationContext.runAnimationGroup { ctx in
                ctx.duration = 0.38
                ctx.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
                captionWindow!.animator().setFrame(frame, display: true)
            }
        } else {
            captionWindow!.setFrame(frame, display: true)
            captionWindow!.orderFrontRegardless()
        }
    }

    // MARK: - Accessibility (cursor control) — robust re-trigger
    // AXIsProcessTrustedWithOptions(prompt:true) is what registers the app
    // in Privacy & Security > Accessibility. It can be suppressed after
    // ad-hoc re-signing / tccutil resets, so expose it in the menu bar too:
    // Himanshu can re-trigger any time without reinstalling.
    @discardableResult
    func requestAccessibility(openSettings: Bool, source: String) -> Bool {
        let promptKey = kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String
        let trusted = AXIsProcessTrustedWithOptions([promptKey: true] as CFDictionary)
        accessibilityTrusted = trusted
        audit("accessibility request via \(source) trusted=\(trusted)")
        if openSettings && !trusted { openAccessibilitySettings() }
        return trusted
    }
    func openAccessibilitySettings() {
        if let url = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility") {
            NSWorkspace.shared.open(url)
        }
    }
    @objc func enableCursorControl() {
        if requestAccessibility(openSettings: true, source: "menu") {
            showCaption("Cursor control pehle se ON hai", at: nil, centre: true)
        } else {
            showCaption("List mein Aria Overlay ON karo — na dikhe to + dabakar Applications se Aria Overlay chuno", at: nil, centre: true)
        }
    }

    func menuWillOpen(_ menu: NSMenu) {
        accessibilityTrusted = AXIsProcessTrusted()
        screenRecordingGranted = CGPreflightScreenCaptureAccess()
        let ago = Int(Date().timeIntervalSince(lastFrameOKAt))
        menu.removeAllItems()
        menu.addItem(NSMenuItem(title: "Screen capture: \(ago < 5 ? "LIVE (frame \(ago)s pehle)" : "band hai — Screen Recording ON karo")", action: nil, keyEquivalent: ""))
        menu.addItem(NSMenuItem(title: "Screen Recording: \(screenRecordingGranted ? "ON" : "OFF — Settings > Privacy & Security > Screen Recording > Aria Overlay ON, phir app dobara kholo")", action: nil, keyEquivalent: ""))
        menu.addItem(NSMenuItem(title: "Accessibility: \(accessibilityTrusted ? "ON" : "OFF — Settings mein Aria Overlay ON karo")", action: nil, keyEquivalent: ""))
        menu.addItem(NSMenuItem(title: "Cursor move/click/type: \(config.cursorMoveEnabled ? "ON" : "OFF")", action: nil, keyEquivalent: ""))
        if !accessibilityTrusted {
            menu.addItem(NSMenuItem(title: "Enable Cursor Control (Accessibility)…", action: #selector(enableCursorControl), keyEquivalent: ""))
        }
        menu.addItem(NSMenuItem(title: paused ? "Resume capture" : "Pause capture", action: #selector(togglePause), keyEquivalent: ""))
        menu.addItem(NSMenuItem(title: "Quit Aria Overlay", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q"))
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
            if Date().timeIntervalSince(self.lastFrameOKAt) < 2 { return } // SCK live
            if !self.sckRunning { self.startSCKIfAvailable() }
            self.captureFallback()
        }
        RunLoop.main.add(t, forMode: .common)
    }

    func startSCKIfAvailable() {
        #if canImport(ScreenCaptureKit)
        if #available(macOS 12.3, *) {
            if sckRunning { return }
            let sck = SCKCapture()
            sck.onImage = { [weak self] cg in self?.sendFrame(cg, source: "native-sck") }
            sck.onError = { [weak self] in self?.sckRunning = false; self?.sckObject = nil }
            sckObject = sck
            sckRunning = true
            sck.start(overlayWindowID: CGWindowID(window.windowNumber))
        }
        #endif
    }

    func captureFallback() {
        // Everything BELOW the overlay window: Aria sees the real screen,
        // not her own caption. Works macOS 11+ (deprecated later, still runs).
        guard let cg = CGWindowListCreateImage(.infinite, .optionOnScreenBelowWindow,
                                               CGWindowID(window.windowNumber),
                                               [.bestResolution]) else { return }
        sendFrame(cg, source: "native-cg")
    }

    func sendFrame(_ cgIn: CGImage, source: String) {
        frameQueue.async { [weak self] in
            guard let self = self, !self.paused, !self.frameSending,
                  Date().timeIntervalSince(self.lastFrameSentAt) >= 0.18 else { return }
            self.frameSending = true
            self.lastFrameSentAt = Date()
            defer { self.frameSending = false }
            var cg = cgIn
            if cg.width > 1024 {
                let h = max(2, cg.height * 1024 / cg.width)
                if let ctx = CGContext(data: nil, width: 1024, height: h, bitsPerComponent: 8,
                                       bytesPerRow: 0, space: CGColorSpaceCreateDeviceRGB(),
                                       bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) {
                    ctx.interpolationQuality = .medium
                    ctx.draw(cg, in: CGRect(x: 0, y: 0, width: 1024, height: h))
                    if let scaled = ctx.makeImage() { cg = scaled }
                }
            }
            let rep = NSBitmapImageRep(cgImage: cg)
            guard let jpeg = rep.representation(using: .jpeg, properties: [.compressionFactor: 0.55]),
                  let url = URL(string: self.config.baseURL + "/api/frame") else { return }
            self.frameSeq += 1
            let body: [String: Any] = [
                "image": "data:image/jpeg;base64," + jpeg.base64EncodedString(),
                "w": cg.width, "h": cg.height, "source": source,
                "seq": self.frameSeq,
                "capturedAt": Int(Date().timeIntervalSince1970 * 1000),
            ]
            var req = URLRequest(url: url)
            req.httpMethod = "POST"
            req.setValue("application/json", forHTTPHeaderField: "content-type")
            req.setValue(self.config.userToken, forHTTPHeaderField: "x-user-token")
            req.httpBody = try? JSONSerialization.data(withJSONObject: body)
            req.timeoutInterval = 3
            let sem = DispatchSemaphore(value: 0)
            URLSession.shared.dataTask(with: req) { [weak self] _, resp, _ in
                if (resp as? HTTPURLResponse)?.statusCode == 200 { self?.lastFrameOKAt = Date() }
                sem.signal()
            }.resume()
            _ = sem.wait(timeout: .now() + 3.5)
        }
    }

    // MARK: - Marks (overlay / cursor / click / type)
    func apply(_ marks: Marks) { DispatchQueue.main.async { if marks.at == self.lastMarkAt { return }
        self.lastMarkAt = marks.at
        if let p = marks.capturePaused { self.setPaused(p, source: "aria") }
        if self.paused { return }
        self.view.marks = marks; self.view.displayIfNeeded()
        self.showCaption(marks.caption, at: marks.pointer, centre: marks.captionCentre == true)
        guard self.config.cursorMoveEnabled else { return }
        // Manual takeover: if Himanshu moved his own mouse in the last
        // 1.5s, Aria does not move/click/type. His mouse wins.
        if Date().timeIntervalSince(self.lastUserMouseAt) < 1.5 {
            if marks.click == true || marks.typeText != nil { self.audit("action skipped: user mouse takeover") }
            return
        }
        let act = { [weak self] in
            guard let self = self, !self.paused else { return }
            if let pt = marks.pointer, marks.moveCursor == true || marks.click == true { self.moveCursor(to: pt) }
            if marks.click == true, let pt = marks.pointer { self.audit("click at \(Int(pt.x)),\(Int(pt.y))"); self.click(at: pt) }
            if let t = marks.typeText, !t.isEmpty { self.audit("type \(t.count) chars"); self.type(t) }
        }
        if marks.requiresConfirm == true && (marks.click == true || marks.typeText != nil) {
            // Skydive review pause: show what will happen, wait 3s, Esc cancels.
            self.showCaption("Review: 3s mein action hoga — rokna hai to Esc dabao", at: marks.pointer, centre: false)
            self.audit("review pause before action")
            let work = DispatchWorkItem(block: act); self.pendingAction = work
            DispatchQueue.main.asyncAfter(deadline: .now() + 3, execute: work)
        } else { act() }
    } }
    func connectWS() { var c = URLComponents(string: config.baseURL + "/api/ws"); c?.scheme = "wss"
        c?.queryItems = [URLQueryItem(name: "k", value: config.userToken)]
        guard let url = c?.url else { return }; wsTask = URLSession.shared.webSocketTask(with: url); wsTask?.resume(); receiveWS() }
    func receiveWS() { wsTask?.receive { [weak self] r in guard let self = self else { return }
        switch r { case .success(let msg): if case .string(let str) = msg, let d = str.data(using: .utf8),
          let resp = try? JSONDecoder().decode(MarksResponse.self, from: d), let m = resp.marks { self.apply(m) }
          self.receiveWS()
        case .failure: DispatchQueue.main.asyncAfter(deadline: .now() + 1) { self.connectWS() } } } }
    func poll() {
        if polling { return }; polling = true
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
            guard let data, let resp = try? JSONDecoder().decode(MarksResponse.self, from: data),
                  let marks = resp.marks else { return }
            self.apply(marks)
        }.resume()
    }

    func click(at pt: Point) { let sc = NSScreen.main ?? NSScreen.screens[0]
        let p = CGPoint(x: CGFloat(pt.x) / 1000 * sc.frame.width, y: CGFloat(pt.y) / 1000 * sc.frame.height)
        for t in [CGEventType.leftMouseDown, .leftMouseUp] { CGEvent(mouseEventSource: nil, mouseType: t, mouseCursorPosition: p, mouseButton: .left)?.post(tap: .cghidEventTap); Thread.sleep(forTimeInterval: 0.05) } }
    func type(_ text: String) { for ch in text { let s = String(ch); var u = Array(s.utf16)
        for down in [true, false] { if let e = CGEvent(keyboardEventSource: nil, virtualKey: 0, keyDown: down) { e.keyboardSetUnicodeString(stringLength: u.count, unicodeString: &u); e.post(tap: .cghidEventTap) } }
        Thread.sleep(forTimeInterval: 0.01) } }
    func moveCursor(to pt: Point) {
        let screen = NSScreen.main ?? NSScreen.screens[0]
        let target = CGPoint(x: CGFloat(pt.x) / 1000.0 * screen.frame.width,
                             y: CGFloat(pt.y) / 1000.0 * screen.frame.height)
        suppressMouseUntil = Date().addingTimeInterval(0.6)
        let start = CGEvent(source: nil)?.location ?? target
        for i in 1...8 {
            let t = CGFloat(i) / 8.0
            let p = CGPoint(x: start.x + (target.x - start.x) * t,
                            y: start.y + (target.y - start.y) * t)
            CGWarpMouseCursorPosition(p)
            CGAssociateMouseAndMouseCursorPosition(1)
            Thread.sleep(forTimeInterval: 0.008)
        }
    }
}

let app = NSApplication.shared
app.setActivationPolicy(.accessory) // menu-bar only, no Dock icon
let delegate = AppDelegate()
app.delegate = delegate
app.run()
