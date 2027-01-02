// ForgeCut v1.2.0 (build 6) — ForgeAdda's own Mac video editor.
// Native Swift + AVFoundation only. No ffmpeg, no Instagram Edits, no
// accounts, no uploads: edits Glide recordings locally on Himanshu's Mac.
//
// Modes:
//   GUI (default)            Premiere/CapCut workspace + job-queue watcher
//   --version                print version/build
//   --list                   list ~/Movies/Glide Recordings/*.mp4 as JSON
//   --probe <file>           duration/dims/audio as JSON
//   --render <job.json>      render an edit job (see README for schema)
//   --transcribe <file> [out.txt]  on-device Speech transcript sidecar
//   --check-update [--apply] self-update from manifest (Glide pattern)
//   --selftest               synthetic render proof, prints SELFTEST PASS
//
// Template (locked 2 Jan 2027): BLACK ink #0B0B0C background, white text,
// signal lime #C6F135, header band top at y=300, stage 640..1320,
// footer 1820..1920, canvas 1080x1920. Complete-sentence captions only.
import Cocoa
import AVKit
import QuartzCore
import AVFoundation
import CoreImage
import CryptoKit
import Speech

let FC_VERSION = "1.2.0"
let FC_BUILD = 6
let CANVAS_W: CGFloat = 1080
let CANVAS_H: CGFloat = 1920
let HEADER_Y_TOP: CGFloat = 300          // requirement: y >= 300
let HEADER_H: CGFloat = 300
let STAGE_Y_TOP: CGFloat = 640
let STAGE_H: CGFloat = 680
let FOOTER_Y_TOP: CGFloat = 1820
// Build6 format presets: Reel/Shorts keep the locked 1080x1920 header
// y=300 template; YouTube 16:9, square and 4:5 scale the same ink/lime
// system. Geometry is top-left origin, like the job schema.
struct CanvasFormat {
    var name: String; var w: CGFloat; var h: CGFloat
    var headerY: CGFloat; var headerH: CGFloat
    var stageY: CGFloat; var stageH: CGFloat
    var footerY: CGFloat; var captionBottom: CGFloat
    var headerFont: CGFloat; var captionFont: CGFloat
}
func formatPreset(_ name: String?) -> CanvasFormat {
    switch (name ?? "reel").lowercased() {
    case "youtube", "16:9", "landscape", "yt":
        return CanvasFormat(name: "youtube", w: 1920, h: 1080, headerY: 48,
            headerH: 150, stageY: 228, stageH: 640, footerY: 972,
            captionBottom: 150, headerFont: 64, captionFont: 44)
    case "square", "1:1":
        return CanvasFormat(name: "square", w: 1080, h: 1080, headerY: 96,
            headerH: 200, stageY: 332, stageH: 500, footerY: 940,
            captionBottom: 180, headerFont: 72, captionFont: 46)
    case "portrait45", "4:5", "portrait":
        return CanvasFormat(name: "portrait45", w: 1080, h: 1350, headerY: 160,
            headerH: 240, stageY: 440, stageH: 640, footerY: 1210,
            captionBottom: 210, headerFont: 80, captionFont: 50)
    case "shorts", "short":
        return CanvasFormat(name: "shorts", w: CANVAS_W, h: CANVAS_H,
            headerY: HEADER_Y_TOP, headerH: HEADER_H, stageY: STAGE_Y_TOP,
            stageH: STAGE_H, footerY: FOOTER_Y_TOP, captionBottom: 300,
            headerFont: 88, captionFont: 54)
    default:  // reel 9:16, locked template
        return CanvasFormat(name: "reel", w: CANVAS_W, h: CANVAS_H,
            headerY: HEADER_Y_TOP, headerH: HEADER_H, stageY: STAGE_Y_TOP,
            stageH: STAGE_H, footerY: FOOTER_Y_TOP, captionBottom: 300,
            headerFont: 88, captionFont: 54)
    }
}
// Motion presets (CapCut/Premiere-class, native CALayer, Rs0): kinetic
// word-stagger header, spring-pop captions, slide-up, fade, wipe edge.
let MOTION_PRESETS = ["kinetic", "spring-pop", "slide-up", "fade", "wipe", "none"]
func fontName(_ job: Job, bold: Bool) -> String {
    // Free-font names used if installed on the Mac (Archivo/Inter are the
    // ForgeAdda brand fonts, Anton/Archivo Black kinetic display);
    // CTFont substitutes a system face when absent -- never a download.
    switch (job.font ?? "archivo").lowercased() {
    case "inter": return bold ? "Inter-Bold" : "Inter-Regular"
    case "anton": return "Anton-Regular"
    case "archivo-black": return "ArchivoBlack-Regular"
    case "helvetica": return bold ? "Helvetica-Bold" : "Helvetica"
    default: return bold ? "Archivo-Bold" : "Archivo-Regular"
    }
}
let INK = NSColor(red: 0x0B/255, green: 0x0B/255, blue: 0x0C/255, alpha: 1)
let LIME = NSColor(red: 0xC6/255, green: 0xF1/255, blue: 0x35/255, alpha: 1)
let WHITE = NSColor.white
let RECORDINGS_DIR = FileManager.default.homeDirectoryForCurrentUser
    .appendingPathComponent("Movies/Glide Recordings")
let QUEUE_DIR = RECORDINGS_DIR.appendingPathComponent("ForgeCut/jobs")
let DEFAULT_MANIFEST = "https://screen-share.scrollstopper-studios.workers.dev/forgecut-update.json"

func logLine(_ s: String) { print(s); fflush(stdout) }
func fail(_ s: String) -> Never {
    FileHandle.standardError.write(("ERROR: " + s + "\n").data(using: .utf8)!)
    exit(1)
}
func jsonString(_ obj: Any) -> String {
    let d = try! JSONSerialization.data(withJSONObject: obj,
                                        options: [.prettyPrinted, .sortedKeys])
    return String(data: d, encoding: .utf8)!
}
func expand(_ p: String) -> URL {
    URL(fileURLWithPath: NSString(string: p).expandingTildeInPath)
}
func sha256Hex(_ url: URL) -> String {
    let data = (try? Data(contentsOf: url)) ?? Data()
    return SHA256.hash(data: data).map { String(format: "%02x", $0) }.joined()
}

// MARK: - Job schema
struct InputSpec: Codable {
    var path: String
    var start: Double?
    var end: Double?
}
struct BlurSpec: Codable {
    var start: Double
    var end: Double
    var x: Double?; var y: Double?; var w: Double?; var h: Double?  // canvas px, top-left origin
}
struct VoiceoverSpec: Codable {
    var path: String
    var mode: String?        // "replace" (default) | "mix"
    var volume: Double?      // voiceover volume, default 1.0
    var originalVolume: Double?  // in mix mode, default 0.25 (ducked)
}
struct VoiceCloneSpec: Codable {
    var provider: String?     // hook only: no clone is generated in-app
    var consent: Bool?        // must be true or the render is refused
    var disclosure: String?   // burned into caption.txt, AI label stays ON
}
struct AvatarSpec: Codable {
    var provider: String?     // hook only: avatar video arrives as an input
    var consent: Bool?
    var disclosure: String?
}
struct Job: Codable {
    var inputs: [InputSpec]
    var output: String
    var header: String?
    var eyebrow: String?
    var footer: String?
    var srt: String?
    var strictCaptions: Bool?
    var blurSegments: [BlurSpec]?
    var voiceover: VoiceoverSpec?
    var coverTime: Double?
    var qaCount: Int?
    var transcript: Bool?
    var captionLine: [String]?
    var format: String?       // reel|shorts|youtube|square|portrait45
    var motion: String?       // kinetic|spring-pop|slide-up|fade|wipe|none
    var font: String?         // archivo|inter|anton|archivo-black|helvetica
    var cameraZoom: Double?   // Theatre-style push-in, e.g. 1.10
    var engines: [String]?    // reel-engine hooks: physics|camera|bloom|dof|synth|blender|hyperframes|ffmpeg|describe|world
    var voiceClone: VoiceCloneSpec?
    var avatar: AvatarSpec?
}

// MARK: - SRT
struct Cue { var start: Double; var end: Double; var text: String }
func parseSRT(_ url: URL) -> [Cue] {
    guard let raw = try? String(contentsOf: url, encoding: .utf8) else {
        fail("cannot read SRT \(url.path)")
    }
    func ts(_ s: String) -> Double {
        let p = s.trimmingCharacters(in: .whitespaces)
            .replacingOccurrences(of: ",", with: ".").split(separator: ":")
        guard p.count == 3 else { return 0 }
        return (Double(p[0]) ?? 0) * 3600 + (Double(p[1]) ?? 0) * 60 + (Double(p[2]) ?? 0)
    }
    var cues: [Cue] = []
    for block in raw.components(separatedBy: "\n\n") {
        let lines = block.split(separator: "\n").map(String.init)
            .filter { !$0.trimmingCharacters(in: .whitespaces).isEmpty }
        guard let timing = lines.first(where: { $0.contains("-->") }) else { continue }
        let parts = timing.components(separatedBy: "-->")
        guard parts.count == 2 else { continue }
        let body = lines.filter { !$0.contains("-->") && Int($0.trimmingCharacters(in: .whitespaces)) == nil }
        let text = body.joined(separator: "\n").trimmingCharacters(in: .whitespaces)
        if !text.isEmpty {
            cues.append(Cue(start: ts(parts[0]), end: ts(parts[1]), text: text))
        }
    }
    return cues
}
func captionWarnings(_ cues: [Cue]) -> [String] {
    var w: [String] = []
    for (i, c) in cues.enumerated() {
        let joined = c.text.replacingOccurrences(of: "\n", with: " ")
        if let last = joined.last, !".!?…\"'”".contains(last) {
            w.append("cue \(i + 1): not a complete sentence: \(joined)")
        }
        if joined.count > 84 { w.append("cue \(i + 1): \(joined.count) chars (>84)") }
        if c.text.split(separator: "\n").count > 2 { w.append("cue \(i + 1): >2 lines") }
        if c.end <= c.start { w.append("cue \(i + 1): end <= start") }
    }
    return w
}

// MARK: - Probe / list
func probeDict(_ url: URL) -> [String: Any] {
    let asset = AVURLAsset(url: url)
    let dur = CMTimeGetSeconds(asset.duration)
    var d: [String: Any] = ["path": url.path, "duration_s": dur.isFinite ? dur : 0]
    if let v = asset.tracks(withMediaType: .video).first {
        let rect = CGRect(origin: .zero, size: v.naturalSize).applying(v.preferredTransform)
        d["width"] = Int(abs(rect.width)); d["height"] = Int(abs(rect.height))
        d["fps"] = Double(v.nominalFrameRate)
    }
    d["has_audio"] = !asset.tracks(withMediaType: .audio).isEmpty
    if let attrs = try? FileManager.default.attributesOfItem(atPath: url.path),
       let size = attrs[.size] as? NSNumber { d["bytes"] = size.intValue }
    return d
}
func listRecordings() -> [URL] {
    let fm = FileManager.default
    guard let items = try? fm.contentsOfDirectory(at: RECORDINGS_DIR,
                                                  includingPropertiesForKeys: nil) else { return [] }
    return items.filter { $0.pathExtension.lowercased() == "mp4" }
        .sorted { $0.lastPathComponent < $1.lastPathComponent }
}

// MARK: - Audio level scan (loudnorm approximation)
// AVFoundation has no loudnorm. We scan peak/RMS and apply a gain that
// targets roughly -14 LUFS programme level, peak-capped. Report says
// "approx" honestly; exact loudnorm stays in the workspace edit.py.
func scanLevels(_ asset: AVAsset) -> (peak: Double, rms: Double) {
    guard let track = asset.tracks(withMediaType: .audio).first,
          let reader = try? AVAssetReader(asset: asset) else { return (0, 0) }
    let settings: [String: Any] = [
        AVFormatIDKey: kAudioFormatLinearPCM,
        AVLinearPCMBitDepthKey: 32,
        AVLinearPCMIsFloatKey: true,
        AVLinearPCMIsNonInterleaved: false,
        AVNumberOfChannelsKey: 1,
        AVSampleRateKey: 48000,
    ]
    let out = AVAssetReaderTrackOutput(track: track, outputSettings: settings)
    guard reader.canAdd(out) else { return (0, 0) }
    reader.add(out)
    guard reader.startReading() else { return (0, 0) }
    var peak = 0.0, sumSq = 0.0, count = 0.0
    while let buf = out.copyNextSampleBuffer() {
        guard let block = CMSampleBufferGetDataBuffer(buf) else { continue }
        var len = 0; var ptr: UnsafeMutablePointer<Int8>?
        CMBlockBufferGetDataPointer(block, atOffset: 0, lengthAtOffsetOut: nil,
                                    totalLengthOut: &len, dataPointerOut: &ptr)
        guard let p = ptr, len >= 4 else { continue }
        let n = len / 4
        p.withMemoryRebound(to: Float.self, capacity: n) { fp in
            for i in 0..<n {
                let v = Double(fp[i]); let a = abs(v)
                if a > peak { peak = a }
                sumSq += v * v; count += 1
            }
        }
    }
    reader.cancelReading()
    return (peak, count > 0 ? sqrt(sumSq / count) : 0)
}
func normGain(peak: Double, rms: Double) -> Double {
    guard rms > 0.0001, peak > 0 else { return 1.0 }
    // Target RMS ~ -17 dBFS ≈ -14 LUFS for speech; cap so peak <= -1.5 dBFS.
    let targetRMS = pow(10.0, -17.0 / 20.0)
    var g = targetRMS / rms
    let maxByPeak = pow(10.0, -1.5 / 20.0) / peak
    g = min(g, maxByPeak, 4.0)
    return max(g, 0.1)
}

// MARK: - Export helper
func export(_ asset: AVAsset, to url: URL,
            videoComposition: AVVideoComposition?,
            audioMix: AVAudioMix?) -> Bool {
    try? FileManager.default.removeItem(at: url)
    guard let session = AVAssetExportSession(asset: asset,
                                             presetName: AVAssetExportPresetHighestQuality) else {
        logLine("export session unavailable for \(url.lastPathComponent)"); return false
    }
    session.outputURL = url
    session.outputFileType = .mp4
    session.shouldOptimizeForNetworkUse = true
    session.videoComposition = videoComposition
    session.audioMix = audioMix
    let sem = DispatchSemaphore(value: 0)
    session.exportAsynchronously { sem.signal() }
    sem.wait()
    if session.status != .completed {
        logLine("export failed \(url.lastPathComponent): \(String(describing: session.error))")
        return false
    }
    return true
}
func stageTransform(track: AVAssetTrack, fmt: CanvasFormat) -> CGAffineTransform {
    let rect = CGRect(origin: .zero, size: track.naturalSize)
        .applying(track.preferredTransform)
    let w = abs(rect.width), h = abs(rect.height)
    guard w > 0, h > 0 else { return .identity }
    let scale = min(fmt.w / w, fmt.stageH / h)
    let tx = (fmt.w - w * scale) / 2 - rect.origin.x * scale
    let ty = fmt.stageY + (fmt.stageH - h * scale) / 2 - rect.origin.y * scale
    return track.preferredTransform
        .concatenating(CGAffineTransform(scaleX: scale, y: scale))
        .concatenating(CGAffineTransform(translationX: tx, y: ty))
}

// MARK: - Overlay layers (CALayer origin is bottom-left: y = H - yTop - h)
func layerY(_ fmt: CanvasFormat, _ yTop: CGFloat, _ h: CGFloat) -> CGFloat {
    fmt.h - yTop - h
}
func textLayer(_ text: String, size: CGFloat, color: NSColor, bold: Bool = true,
               frame: CGRect, align: CATextLayerAlignmentMode = .center,
               font: String = "Helvetica-Bold") -> CATextLayer {
    let l = CATextLayer()
    l.string = text
    l.font = CTFontCreateWithName(font as CFString, size, nil)
    l.fontSize = size
    l.foregroundColor = color.cgColor
    l.alignmentMode = align
    l.isWrapped = true
    l.contentsScale = 2
    l.frame = frame
    return l
}
func motionAnim(_ layer: CALayer, preset: String, delay: Double,
                rise: CGFloat = 60) {
    // Deterministic CALayer motion, timed from composition zero so the
    // export (not wall clock) drives it. AVCoreAnimationBeginTimeAtZero
    // is the export timeline origin.
    guard preset != "none" else { return }
    let t0 = AVCoreAnimationBeginTimeAtZero + delay
    func add(_ a: CAAnimation, _ key: String) {
        a.beginTime = t0; a.fillMode = .backwards; a.isRemovedOnCompletion = false
        layer.add(a, forKey: key)
    }
    switch preset {
    case "fade":
        let a = CABasicAnimation(keyPath: "opacity")
        a.fromValue = 0; a.toValue = 1; a.duration = 0.45; add(a, "fc-fade")
    case "spring-pop":
        let a = CASpringAnimation(keyPath: "transform.scale")
        a.fromValue = 0.82; a.toValue = 1; a.damping = 11; a.stiffness = 220
        a.mass = 1; a.duration = a.settlingDuration; add(a, "fc-pop")
        let f = CABasicAnimation(keyPath: "opacity")
        f.fromValue = 0; f.toValue = 1; f.duration = 0.25; add(f, "fc-pop-fade")
    case "wipe":
        let a = CABasicAnimation(keyPath: "transform.scale.x")
        a.fromValue = 0.02; a.toValue = 1; a.duration = 0.5
        a.timingFunction = CAMediaTimingFunction(name: .easeOut); add(a, "fc-wipe")
    default:  // kinetic + slide-up: rise with ease-out, slight overshoot feel
        let a = CABasicAnimation(keyPath: "position.y")
        a.fromValue = layer.position.y - rise; a.toValue = layer.position.y
        a.duration = 0.55
        a.timingFunction = CAMediaTimingFunction(controlPoints: 0.16, 1, 0.3, 1)
        add(a, "fc-rise")
        let f = CABasicAnimation(keyPath: "opacity")
        f.fromValue = 0; f.toValue = 1; f.duration = 0.35; add(f, "fc-rise-fade")
    }
}
func overlayLayer(job: Job, cues: [Cue], fmt: CanvasFormat) -> CALayer {
    let preset = (job.motion ?? "kinetic").lowercased()
    let parent = CALayer()
    parent.frame = CGRect(x: 0, y: 0, width: fmt.w, height: fmt.h)
    parent.isGeometryFlipped = false
    let bg = CALayer()
    bg.frame = parent.frame; bg.backgroundColor = INK.cgColor
    parent.addSublayer(bg)
    // Lime header band (reel/shorts: top edge exactly y=300, locked).
    let band = CALayer()
    band.frame = CGRect(x: 0, y: layerY(fmt, fmt.headerY, fmt.headerH),
                        width: fmt.w, height: fmt.headerH)
    band.backgroundColor = LIME.cgColor
    parent.addSublayer(band)
    motionAnim(band, preset: preset == "kinetic" ? "wipe" : preset, delay: 0)
    let eyebrow = job.eyebrow ?? "HYPE X-RAY"
    let eye = textLayer(eyebrow, size: fmt.headerFont * 0.4, color: INK,
        frame: CGRect(x: 40, y: layerY(fmt, fmt.headerY + fmt.headerH * 0.08,
                      fmt.headerFont * 0.55),
                      width: fmt.w - 80, height: fmt.headerFont * 0.55),
        font: fontName(job, bold: true))
    parent.addSublayer(eye); motionAnim(eye, preset: preset, delay: 0.08)
    let header = (job.header ?? "I CREATED\nMY OWN SKYDIVE")
        .replacingOccurrences(of: "\\n", with: "\n")
    // Kinetic: each header line staggers in (word-stagger feel, line-safe
    // for complete-sentence headers); other presets animate as one block.
    let lines = header.split(separator: "\n").map(String.init)
    let lineH = fmt.headerH * 0.62 / CGFloat(max(1, lines.count))
    for (i, line) in lines.enumerated() {
        let yTop = fmt.headerY + fmt.headerH * 0.3 + CGFloat(i) * lineH
        let l = textLayer(line, size: fmt.headerFont, color: INK,
            frame: CGRect(x: 40, y: layerY(fmt, yTop, lineH),
                          width: fmt.w - 80, height: lineH),
            font: fontName(job, bold: true))
        parent.addSublayer(l)
        motionAnim(l, preset: preset, delay: 0.15 + Double(i) * 0.14)
    }
    let foot = CALayer()
    foot.frame = CGRect(x: 0, y: layerY(fmt, fmt.footerY, fmt.h - fmt.footerY),
                        width: fmt.w, height: fmt.h - fmt.footerY)
    foot.backgroundColor = INK.cgColor
    parent.addSublayer(foot)
    let edge = CALayer()
    edge.frame = CGRect(x: 0, y: layerY(fmt, fmt.footerY, fmt.h - fmt.footerY),
                        width: 18, height: fmt.h - fmt.footerY)
    edge.backgroundColor = LIME.cgColor
    parent.addSublayer(edge)
    motionAnim(edge, preset: "wipe", delay: 0.3)
    let footText = textLayer(job.footer ?? "HYPE X-RAY  —  PROOF, NOT HYPE",
        size: fmt.captionFont * 0.68, color: WHITE,
        frame: CGRect(x: 40, y: layerY(fmt, fmt.footerY + 24, fmt.captionFont),
                      width: fmt.w - 80, height: fmt.captionFont),
        font: fontName(job, bold: true))
    parent.addSublayer(footText); motionAnim(footText, preset: "fade", delay: 0.35)
    // Burned captions: ink on lime, clear of footer + platform UI zones.
    for cue in cues {
        let lines = max(1, cue.text.split(separator: "\n").count)
        let h: CGFloat = CGFloat(lines) * (fmt.captionFont * 1.26) + 28
        let l = textLayer(cue.text, size: fmt.captionFont, color: INK, frame: CGRect(
            x: 80, y: fmt.captionBottom, width: fmt.w - 160, height: h),
            font: fontName(job, bold: true))
        l.backgroundColor = LIME.cgColor
        l.cornerRadius = 14
        l.beginTime = AVCoreAnimationBeginTimeAtZero + cue.start
        l.duration = max(0.1, cue.end - cue.start)
        l.fillMode = .removed
        parent.addSublayer(l)
        // Caption entrance: spring-pop (CapCut karaoke-pop feel) timed to cue.
        if preset != "none" {
            let a = CASpringAnimation(keyPath: "transform.scale")
            a.fromValue = 0.9; a.toValue = 1; a.damping = 13; a.stiffness = 260
            a.mass = 1; a.duration = min(a.settlingDuration, max(0.1, cue.end - cue.start))
            a.beginTime = AVCoreAnimationBeginTimeAtZero + cue.start
            a.fillMode = .backwards; a.isRemovedOnCompletion = false
            l.add(a, forKey: "fc-caption-pop")
        }
    }
    return parent
}

// MARK: - Render pipeline (pass 1 stage, pass 2 blur, pass 3 overlays+audio)
struct RenderResult {
    var report: [String: Any]
    var output: URL
}
func render(job: Job) -> RenderResult? {
    let fm = FileManager.default
    let outURL = expand(job.output)
    try? fm.createDirectory(at: outURL.deletingLastPathComponent(),
                            withIntermediateDirectories: true)
    let work = outURL.deletingLastPathComponent().appendingPathComponent(".forgecut-work")
    try? fm.createDirectory(at: work, withIntermediateDirectories: true)

    let fmt = formatPreset(job.format)
    // Voice-clone / avatar hooks: consent + disclosure are mandatory.
    // ForgeCut generates neither in-app; cloned voice arrives as the
    // voiceover file, avatar as an input clip, both labelled.
    if let vc = job.voiceClone, vc.consent != true {
        logLine("voiceClone refused: consent must be true (recorded consent of the voice owner)")
        return nil
    }
    if let av = job.avatar, av.consent != true {
        logLine("avatar refused: consent must be true (recorded consent of the person)")
        return nil
    }
    var cues: [Cue] = []
    if let srt = job.srt { cues = parseSRT(expand(srt)) }
    let warnings = captionWarnings(cues)
    for w in warnings { logLine("CAPTION WARNING: \(w)") }
    if job.strictCaptions == true && !warnings.isEmpty {
        logLine("caption QA failed (strictCaptions)"); return nil
    }

    // Pass 1: concatenate trimmed segments, stage onto black canvas.
    let comp = AVMutableComposition()
    guard let vTrack = comp.addMutableTrack(withMediaType: .video,
                                            preferredTrackID: kCMPersistentTrackID_Invalid)
    else { logLine("cannot create composition tracks"); return nil }
    // Audio track created lazily: an empty audio track makes export fail
    // with AVFoundation -11838 (unsupported media) on silent sources.
    var aTrack: AVMutableCompositionTrack?
    var cursor = CMTime.zero
    var firstVideoTrack: AVAssetTrack?
    var hasSourceAudio = false
    for input in job.inputs {
        let url = expand(input.path)
        guard fm.fileExists(atPath: url.path) else {
            logLine("input not found: \(url.path)"); return nil
        }
        let asset = AVURLAsset(url: url)
        let dur = CMTimeGetSeconds(asset.duration)
        let start = max(0, input.start ?? 0)
        let end = min(dur, input.end ?? dur)
        guard end > start else { logLine("bad segment \(start)-\(end) for \(url.path)"); return nil }
        let range = CMTimeRange(start: CMTime(seconds: start, preferredTimescale: 600),
                                duration: CMTime(seconds: end - start, preferredTimescale: 600))
        if let vt = asset.tracks(withMediaType: .video).first {
            if firstVideoTrack == nil { firstVideoTrack = vt }
            do { try vTrack.insertTimeRange(range, of: vt, at: cursor) }
            catch { logLine("video insert failed: \(error)"); return nil }
        }
        if let at = asset.tracks(withMediaType: .audio).first {
            hasSourceAudio = true
            if aTrack == nil {
                aTrack = comp.addMutableTrack(withMediaType: .audio,
                                              preferredTrackID: kCMPersistentTrackID_Invalid)
            }
            do { try aTrack?.insertTimeRange(range, of: at, at: cursor) }
            catch { logLine("audio insert failed: \(error)"); return nil }
        }
        cursor = CMTimeAdd(cursor, range.duration)
    }
    let totalDur = CMTimeGetSeconds(cursor)
    let vc1 = AVMutableVideoComposition()
    vc1.renderSize = CGSize(width: fmt.w, height: fmt.h)
    vc1.frameDuration = CMTime(value: 1, timescale: 30)
    let inst1 = AVMutableVideoCompositionInstruction()
    inst1.backgroundColor = INK.cgColor
    inst1.timeRange = CMTimeRange(start: .zero, duration: cursor)
    let li1 = AVMutableVideoCompositionLayerInstruction(assetTrack: vTrack)
    if let fvt = firstVideoTrack {
        let base = stageTransform(track: fvt, fmt: fmt)
        li1.setTransform(base, at: .zero)
        // Theatre-style camera push-in (reel-engine camera track, native).
        if let zoom = job.cameraZoom, zoom > 1.0, zoom <= 1.6 {
            let cx = fmt.w / 2, cy = fmt.stageY + fmt.stageH / 2
            let pushed = base
                .concatenating(CGAffineTransform(translationX: -cx, y: -cy))
                .concatenating(CGAffineTransform(scaleX: CGFloat(zoom), y: CGFloat(zoom)))
                .concatenating(CGAffineTransform(translationX: cx, y: cy))
            li1.setTransformRamp(fromStart: base, toEnd: pushed,
                                 timeRange: CMTimeRange(start: .zero, duration: cursor))
        }
    }
    inst1.layerInstructions = [li1]
    vc1.instructions = [inst1]
    let pass1 = work.appendingPathComponent("pass1.mp4")
    logLine("pass 1/3 stage+trim (\(String(format: "%.1f", totalDur))s)")
    guard export(comp, to: pass1, videoComposition: vc1, audioMix: nil) else { return nil }

    // Pass 2: privacy blur segments (CoreImage gaussian, time-gated).
    var current = pass1
    let blurs = job.blurSegments ?? []
    if !blurs.isEmpty {
        let asset2 = AVURLAsset(url: pass1)
        let vc2 = AVMutableVideoComposition(asset: asset2, applyingCIFiltersWithHandler: { request in
            let t = CMTimeGetSeconds(request.compositionTime)
            var img = request.sourceImage
            for b in blurs where t >= b.start && t <= b.end {
                // Canvas coords are top-left origin; CIImage is bottom-left.
                let x = b.x ?? 0, yTop = b.y ?? 0
                let w = b.w ?? Double(fmt.w), h = b.h ?? Double(fmt.h)
                let rect = CGRect(x: x, y: Double(fmt.h) - yTop - h, width: w, height: h)
                let cropped = img.cropped(to: rect)
                    .applyingFilter("CIGaussianBlur", parameters: [kCIInputRadiusKey: 28])
                    .cropped(to: rect)
                img = cropped.composited(over: img)
            }
            request.finish(with: img, context: nil)
        })
        vc2.renderSize = CGSize(width: fmt.w, height: fmt.h)
        vc2.frameDuration = CMTime(value: 1, timescale: 30)
        let pass2 = work.appendingPathComponent("pass2.mp4")
        logLine("pass 2/3 privacy blur (\(blurs.count) segment(s))")
        guard export(asset2, to: pass2, videoComposition: vc2, audioMix: nil) else { return nil }
        current = pass2
    } else {
        logLine("pass 2/3 privacy blur skipped (none requested)")
    }

    // Pass 3: header/captions/footer overlays + voiceover + level gain.
    let asset3 = AVURLAsset(url: current)
    let comp3 = AVMutableComposition()
    guard let v3 = comp3.addMutableTrack(withMediaType: .video,
                                         preferredTrackID: kCMPersistentTrackID_Invalid),
          let srcV = asset3.tracks(withMediaType: .video).first else {
        logLine("pass3 video track missing"); return nil
    }
    let fullRange = CMTimeRange(start: .zero, duration: asset3.duration)
    do { try v3.insertTimeRange(fullRange, of: srcV, at: .zero) }
    catch { logLine("pass3 insert failed: \(error)"); return nil }
    var mixParams: [AVMutableAudioMixInputParameters] = []
    var gainApplied = 1.0
    let voMode = job.voiceover?.mode ?? "replace"
    if hasSourceAudio, let srcA = asset3.tracks(withMediaType: .audio).first,
       !(job.voiceover != nil && voMode == "replace") {
        if let a3 = comp3.addMutableTrack(withMediaType: .audio,
                                          preferredTrackID: kCMPersistentTrackID_Invalid) {
            try? a3.insertTimeRange(fullRange, of: srcA, at: .zero)
            let levels = scanLevels(asset3)
            gainApplied = normGain(peak: levels.peak, rms: levels.rms)
            var vol = Float(gainApplied)
            if job.voiceover != nil && voMode == "mix" {
                vol *= Float(job.voiceover?.originalVolume ?? 0.25)
            }
            let p = AVMutableAudioMixInputParameters(track: a3)
            p.setVolume(vol, at: .zero)
            mixParams.append(p)
        }
    }
    if let vo = job.voiceover {
        let voURL = expand(vo.path)
        guard fm.fileExists(atPath: voURL.path) else {
            logLine("voiceover not found: \(voURL.path)"); return nil
        }
        let voAsset = AVURLAsset(url: voURL)
        if let voTrack = voAsset.tracks(withMediaType: .audio).first,
           let aVO = comp3.addMutableTrack(withMediaType: .audio,
                                           preferredTrackID: kCMPersistentTrackID_Invalid) {
            let voDur = min(CMTimeGetSeconds(voAsset.duration), totalDur)
            let r = CMTimeRange(start: .zero,
                                duration: CMTime(seconds: voDur, preferredTimescale: 600))
            try? aVO.insertTimeRange(r, of: voTrack, at: .zero)
            let p = AVMutableAudioMixInputParameters(track: aVO)
            p.setVolume(Float(vo.volume ?? 1.0), at: .zero)
            mixParams.append(p)
        }
    }
    let vc3 = AVMutableVideoComposition()
    vc3.renderSize = CGSize(width: fmt.w, height: fmt.h)
    vc3.frameDuration = CMTime(value: 1, timescale: 30)
    let inst3 = AVMutableVideoCompositionInstruction()
    inst3.backgroundColor = INK.cgColor
    inst3.timeRange = fullRange
    inst3.layerInstructions = [AVMutableVideoCompositionLayerInstruction(assetTrack: v3)]
    vc3.instructions = [inst3]
    let videoLayer = CALayer()
    videoLayer.frame = CGRect(x: 0, y: 0, width: fmt.w, height: fmt.h)
    // AVVideoCompositionCoreAnimationTool(postProcessingAsVideoLayer:in:)
    // requires the video layer inside the animation layer tree. Insert it
    // directly above overlayLayer's ink background (sublayer 0) and below
    // header/captions/footer, so the stage shows and overlays sit on top.
    let overlay = overlayLayer(job: job, cues: cues, fmt: fmt)
    overlay.insertSublayer(videoLayer, at: 1)
    vc3.animationTool = AVVideoCompositionCoreAnimationTool(
        postProcessingAsVideoLayer: videoLayer, in: overlay)
    let mix = AVMutableAudioMix()
    mix.inputParameters = mixParams
    logLine("pass 3/3 header+captions+audio")
    guard export(comp3, to: outURL, videoComposition: vc3,
                 audioMix: mixParams.isEmpty ? nil : mix) else { return nil }

    // Cover + QA frames + contact sheet + caption.txt + report.
    let outAsset = AVURLAsset(url: outURL)
    let outDur = CMTimeGetSeconds(outAsset.duration)
    let gen = AVAssetImageGenerator(asset: outAsset)
    gen.appliesPreferredTrackTransform = true
    gen.maximumSize = CGSize(width: fmt.w, height: fmt.h)
    func frameJPEG(at t: Double, to url: URL) -> Bool {
        let time = CMTime(seconds: min(max(t, 0), max(outDur - 0.1, 0)),
                          preferredTimescale: 600)
        guard let cg = try? gen.copyCGImage(at: time, actualTime: nil) else { return false }
        let rep = NSBitmapImageRep(cgImage: cg)
        guard let data = rep.representation(using: .jpeg,
                                            properties: [.compressionFactor: 0.9]) else { return false }
        return (try? data.write(to: url)) != nil
    }
    let outDir = outURL.deletingLastPathComponent()
    let coverURL = outDir.appendingPathComponent("cover.jpg")
    _ = frameJPEG(at: job.coverTime ?? 1.0, to: coverURL)
    let qaDir = outDir.appendingPathComponent("qa")
    try? fm.createDirectory(at: qaDir, withIntermediateDirectories: true)
    let n = max(1, job.qaCount ?? 6)
    var qaTimes: [Double] = []
    var qaImages: [NSImage] = []
    for i in 0..<n {
        let t = outDur * (Double(i) + 0.5) / Double(n)
        qaTimes.append((t * 1000).rounded() / 1000)
        let f = qaDir.appendingPathComponent(String(format: "frame_%02d.jpg", i + 1))
        if frameJPEG(at: t, to: f), let img = NSImage(contentsOf: f) { qaImages.append(img) }
    }
    // Contact sheet 3 cols.
    let cols = 3, rows = (n + cols - 1) / cols
    let tileW: CGFloat = 360, tileH: CGFloat = 360 * fmt.h / fmt.w, pad: CGFloat = 8
    let sheetSize = NSSize(width: CGFloat(cols) * tileW + CGFloat(cols + 1) * pad,
                           height: CGFloat(rows) * tileH + CGFloat(rows + 1) * pad)
    let sheet = NSImage(size: sheetSize)
    sheet.lockFocus()
    INK.setFill(); NSRect(origin: .zero, size: sheetSize).fill()
    for (i, img) in qaImages.enumerated() {
        let col = i % cols, row = i / cols
        let x = pad + CGFloat(col) * (tileW + pad)
        let y = sheetSize.height - pad - CGFloat(row + 1) * tileH - CGFloat(row) * pad
        img.draw(in: NSRect(x: x, y: y, width: tileW, height: tileH))
    }
    sheet.unlockFocus()
    if let tiff = sheet.tiffRepresentation, let rep = NSBitmapImageRep(data: tiff),
       let data = rep.representation(using: .jpeg, properties: [.compressionFactor: 0.9]) {
        try? data.write(to: qaDir.appendingPathComponent("contact-sheet.jpg"))
    }
    let headerTitle = (job.header ?? "I CREATED\nMY OWN SKYDIVE")
        .replacingOccurrences(of: "\\n", with: " ")
        .replacingOccurrences(of: "\n", with: " ")
    var captionLines = [headerTitle.capitalized, "",
                        "I built my own AI operator for my Mac — and made it fix itself.",
                        "Proof, not hype. Full build shown on screen, nothing staged."]
    captionLines += job.captionLine ?? []
    if let vc = job.voiceClone {
        captionLines += ["", vc.disclosure
            ?? "AI voice disclosure: narration uses a cloned voice with the voice owner's consent. AI label ON."]
    }
    if let av = job.avatar {
        captionLines += ["", av.disclosure
            ?? "AI avatar disclosure: presenter is an AI avatar with the person's consent. AI label ON."]
    }
    captionLines += ["", "AI-assisted edit. AI label ON.", "",
                     "#HypeXRay #BuildInPublic #AI #Mac #Automation"]
    try? (captionLines.joined(separator: "\n") + "\n")
        .write(to: outDir.appendingPathComponent("caption.txt"),
               atomically: true, encoding: .utf8)

    var transcriptPath: String? = nil
    if job.transcript == true {
        let tURL = outDir.appendingPathComponent("transcript.txt")
        transcriptPath = transcribe(file: outURL, to: tURL) ? tURL.path : nil
        if transcriptPath == nil {
            try? "[transcript pending: Speech Recognition not authorised for ForgeCut; enable in Settings > Privacy & Security > Speech Recognition]\n"
                .write(to: tURL, atomically: true, encoding: .utf8)
            transcriptPath = tURL.path + " (pending)"
        }
    }
    let probe = probeDict(outURL)
    let report: [String: Any] = [
        "app": "ForgeCut", "version": FC_VERSION, "build": FC_BUILD,
        "output": outURL.path,
        "inputs": job.inputs.map { $0.path },
        "width": probe["width"] ?? 0, "height": probe["height"] ?? 0,
        "duration_s": (outDur * 1000).rounded() / 1000,
        "has_audio": probe["has_audio"] ?? false,
        "template": ["name": "black", "background": "#0B0B0C",
                     "text": "#FFFFFF", "lime": "#C6F135"],
        "format": fmt.name, "motion": job.motion ?? "kinetic",
        "font": job.font ?? "archivo",
        "camera_zoom": job.cameraZoom ?? 1.0,
        "engines_requested": job.engines ?? [],
        "voice_clone": job.voiceClone.map { ["provider": $0.provider ?? "hook",
            "consent": $0.consent ?? false, "disclosure": "caption.txt"] } as Any? ?? NSNull(),
        "avatar": job.avatar.map { ["provider": $0.provider ?? "hook",
            "consent": $0.consent ?? false, "disclosure": "caption.txt"] } as Any? ?? NSNull(),
        "header": ["text": job.header ?? "I CREATED\nMY OWN SKYDIVE",
                   "band_top_y": Int(fmt.headerY), "band_height": Int(fmt.headerH)],
        "stage": ["y": Int(fmt.stageY), "h": Int(fmt.stageH)],
        "blur_segments": blurs.count,
        "voiceover": job.voiceover.map { ["path": $0.path, "mode": voMode] } as Any? ?? NSNull(),
        "level_gain_applied": (gainApplied * 1000).rounded() / 1000,
        "level_note": "approx -14 LUFS via RMS gain, peak-capped (AVFoundation has no loudnorm)",
        "caption_warnings": warnings,
        "cover": coverURL.path,
        "qa_frame_times_s": qaTimes,
        "transcript": transcriptPath ?? NSNull(),
        "bytes": probe["bytes"] ?? 0,
        "sha256": sha256Hex(outURL),
        "checks": [
            "canvas_matches_format": (probe["width"] as? Int) == Int(fmt.w)
                && (probe["height"] as? Int) == Int(fmt.h),
            "header_y_gte_300": fmt.name == "reel" || fmt.name == "shorts"
                ? fmt.headerY >= 300 : fmt.headerY >= 40,
            "duration_positive": outDur > 0,
            "cover_exists": fm.fileExists(atPath: coverURL.path),
            "contact_sheet_exists": fm.fileExists(
                atPath: qaDir.appendingPathComponent("contact-sheet.jpg").path),
        ],
    ]
    // Reel-engine hook manifest: honest per-engine status on this Mac.
    // Native now: camera (zoom ramp), motion, captions. Sidecar hooks
    // (engines/forgecut_engines.py in workspace): physics, bloom, dof,
    // synth, describe, world. External tools only if already installed.
    let fmgr = FileManager.default
    func toolPresent(_ names: [String]) -> Bool {
        names.contains { fmgr.isExecutableFile(atPath: $0) }
    }
    let engineStatus: [String: String] = [
        "camera": "native (cameraZoom ramp)",
        "motion": "native (CALayer presets)",
        "physics": "sidecar hook (engines/forgecut_engines.py)",
        "bloom": "sidecar hook; native CIBloom is next patch",
        "dof": "sidecar hook",
        "synth": "sidecar hook (procedural WAV -> voiceover/music file)",
        "describe": "sidecar hook + on-device Speech transcript",
        "world": "draft hook only, AI label ON, no local generative claim",
        "hyperframes": toolPresent(["/opt/homebrew/bin/hyperframes",
            "/usr/local/bin/hyperframes"]) ? "installed" : "not installed (optional)",
        "ffmpeg": toolPresent(["/opt/homebrew/bin/ffmpeg",
            "/usr/local/bin/ffmpeg"]) ? "installed (optional sidecar)" : "not installed (not required)",
        "blender": toolPresent(["/Applications/Blender.app/Contents/MacOS/Blender"])
            ? "installed (scene script hook)" : "not installed (optional)",
    ]
    try? jsonString(["requested": job.engines ?? [], "status": engineStatus])
        .write(to: outDir.appendingPathComponent("engines-manifest.json"),
               atomically: true, encoding: .utf8)
    try? jsonString(report).write(to: outDir.appendingPathComponent("qa-report.json"),
                                  atomically: true, encoding: .utf8)
    try? fm.removeItem(at: work)
    return RenderResult(report: report, output: outURL)
}

// MARK: - Transcript sidecar (on-device Speech only, never asks on its own
// in render; CLI --transcribe may request authorisation explicitly)
func transcribe(file: URL, to out: URL, requestAuth: Bool = false) -> Bool {
    let status = SFSpeechRecognizer.authorizationStatus()
    if status != .authorized {
        if !requestAuth { return false }
        let sem = DispatchSemaphore(value: 0)
        SFSpeechRecognizer.requestAuthorization { _ in sem.signal() }
        sem.wait()
        if SFSpeechRecognizer.authorizationStatus() != .authorized { return false }
    }
    guard let recognizer = SFSpeechRecognizer(locale: Locale(identifier: "en-IN")),
          recognizer.isAvailable else { return false }
    let request = SFSpeechURLRecognitionRequest(url: file)
    request.shouldReportPartialResults = false
    if recognizer.supportsOnDeviceRecognition {
        request.requiresOnDeviceRecognition = true
    }
    var finalText: String? = nil
    let sem = DispatchSemaphore(value: 0)
    recognizer.recognitionTask(with: request) { result, error in
        if let result = result, result.isFinal {
            var lines: [String] = []
            var bucket: [String] = []
            var bucketStart: TimeInterval = 0
            for seg in result.bestTranscription.segments {
                if bucket.isEmpty { bucketStart = seg.timestamp }
                bucket.append(seg.substring)
                if seg.timestamp - bucketStart >= 10 {
                    let m = Int(bucketStart) / 60, s = Int(bucketStart) % 60
                    lines.append(String(format: "[%02d:%02d] %@", m, s,
                                        bucket.joined(separator: " ")))
                    bucket = []
                }
            }
            if !bucket.isEmpty {
                let m = Int(bucketStart) / 60, s = Int(bucketStart) % 60
                lines.append(String(format: "[%02d:%02d] %@", m, s,
                                    bucket.joined(separator: " ")))
            }
            finalText = lines.joined(separator: "\n") + "\n"
            sem.signal()
        } else if error != nil {
            sem.signal()
        }
    }
    _ = sem.wait(timeout: .now() + 600)
    guard let text = finalText else { return false }
    return (try? text.write(to: out, atomically: true, encoding: .utf8)) != nil
}

// MARK: - Self-update (Glide pattern: manifest, sha256, backup, rollback)
struct UpdateManifest: Codable {
    var build: Int; var version: String; var url: String; var sha256: String
}
func manifestURL() -> String {
    let cfg = FileManager.default.homeDirectoryForCurrentUser
        .appendingPathComponent(".forgecut.json")
    if let data = try? Data(contentsOf: cfg),
       let obj = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
       let u = obj["updateManifestURL"] as? String { return u }
    return DEFAULT_MANIFEST
}
func checkUpdate(apply: Bool) -> [String: Any] {
    guard let url = URL(string: manifestURL()),
          let data = try? Data(contentsOf: url),
          let m = try? JSONDecoder().decode(UpdateManifest.self, from: data) else {
        return ["status": "manifest_unavailable", "url": manifestURL(),
                "current_build": FC_BUILD]
    }
    if m.build <= FC_BUILD {
        return ["status": "up_to_date", "current_build": FC_BUILD,
                "manifest_build": m.build, "version": m.version]
    }
    if !apply {
        return ["status": "update_available", "current_build": FC_BUILD,
                "manifest_build": m.build, "version": m.version]
    }
    guard let zipURL = URL(string: m.url),
          let zipData = try? Data(contentsOf: zipURL) else {
        return ["status": "download_failed", "manifest_build": m.build]
    }
    let tmp = FileManager.default.temporaryDirectory
        .appendingPathComponent("forgecut-update-\(m.build)")
    try? FileManager.default.createDirectory(at: tmp, withIntermediateDirectories: true)
    let zipPath = tmp.appendingPathComponent("forgecut-mac.zip")
    try? zipData.write(to: zipPath)
    guard sha256Hex(zipPath) == m.sha256.lowercased() else {
        return ["status": "sha256_mismatch", "manifest_build": m.build]
    }
    func runTool(_ path: String, _ args: [String]) -> Bool {
        let p = Process(); p.executableURL = URL(fileURLWithPath: path)
        p.arguments = args
        do { try p.run(); p.waitUntilExit(); return p.terminationStatus == 0 }
        catch { return false }
    }
    guard runTool("/usr/bin/ditto", ["-x", "-k", zipPath.path, tmp.path]) else {
        return ["status": "unzip_failed"]
    }
    // Zip contains ForgeCut/ sources; rebuild via its Install script --update.
    let installer = tmp.appendingPathComponent("ForgeCut/Install-ForgeCut.command")
    guard FileManager.default.fileExists(atPath: installer.path) else {
        return ["status": "installer_missing_in_zip"]
    }
    let ok = runTool("/bin/bash", [installer.path, "--update"])
    return ["status": ok ? "updated" : "install_failed",
            "manifest_build": m.build, "version": m.version]
}

// MARK: - Selftest (synthetic clip + SRT + blur + voiceover WAV)
func writeSineWAV(to url: URL, seconds: Double = 3, freq: Double = 660) {
    let rate = 48000, n = Int(seconds * Double(rate))
    var data = Data()
    func appendLE<T: FixedWidthInteger>(_ v: T) {
        var x = v.littleEndian
        withUnsafeBytes(of: &x) { data.append(contentsOf: $0) }
    }
    data.append("RIFF".data(using: .ascii)!); appendLE(UInt32(36 + n * 2))
    data.append("WAVEfmt ".data(using: .ascii)!); appendLE(UInt32(16))
    appendLE(UInt16(1)); appendLE(UInt16(1)); appendLE(UInt32(rate))
    appendLE(UInt32(rate * 2)); appendLE(UInt16(2)); appendLE(UInt16(16))
    data.append("data".data(using: .ascii)!); appendLE(UInt32(n * 2))
    for i in 0..<n {
        let v = sin(2 * Double.pi * freq * Double(i) / Double(rate)) * 0.3
        appendLE(Int16(v * 32767))
    }
    try? data.write(to: url)
}
func makeSyntheticClip(to url: URL) -> Bool {
    try? FileManager.default.removeItem(at: url)
    guard let writer = try? AVAssetWriter(outputURL: url, fileType: .mp4) else { return false }
    let settings: [String: Any] = [
        AVVideoCodecKey: AVVideoCodecType.h264,
        AVVideoWidthKey: 1280, AVVideoHeightKey: 720,
    ]
    let input = AVAssetWriterInput(mediaType: .video, outputSettings: settings)
    let adaptor = AVAssetWriterInputPixelBufferAdaptor(
        assetWriterInput: input,
        sourcePixelBufferAttributes: [
            kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA,
            kCVPixelBufferWidthKey as String: 1280,
            kCVPixelBufferHeightKey as String: 720,
        ])
    guard writer.canAdd(input) else { return false }
    writer.add(input)
    guard writer.startWriting() else { return false }
    writer.startSession(atSourceTime: .zero)
    for frame in 0..<90 {  // 3s at 30fps
        var pb: CVPixelBuffer?
        CVPixelBufferPoolCreatePixelBuffer(nil, adaptor.pixelBufferPool!, &pb)
        guard let buffer = pb else { return false }
        CVPixelBufferLockBaseAddress(buffer, [])
        if let base = CVPixelBufferGetBaseAddress(buffer) {
            let bytesPerRow = CVPixelBufferGetBytesPerRow(buffer)
            // Lime-ish fill with a moving ink block (blur target).
            for y in 0..<720 {
                let row = base.advanced(by: y * bytesPerRow)
                    .assumingMemoryBound(to: UInt8.self)
                for x in 0..<1280 {
                    let inBlock = x > frame * 10 && x < frame * 10 + 200 && y > 200 && y < 500
                    row[x * 4 + 0] = inBlock ? 0x0C : 0x35  // B
                    row[x * 4 + 1] = inBlock ? 0x0B : 0xF1  // G
                    row[x * 4 + 2] = inBlock ? 0x0B : 0xC6  // R
                    row[x * 4 + 3] = 255
                }
            }
        }
        CVPixelBufferUnlockBaseAddress(buffer, [])
        while !input.isReadyForMoreMediaData { Thread.sleep(forTimeInterval: 0.01) }
        adaptor.append(buffer, withPresentationTime:
                        CMTime(value: CMTimeValue(frame), timescale: 30))
    }
    input.markAsFinished()
    let sem = DispatchSemaphore(value: 0)
    writer.finishWriting { sem.signal() }
    sem.wait()
    return writer.status == .completed
}
func selftest() -> Int32 {
    let dir = FileManager.default.temporaryDirectory
        .appendingPathComponent("forgecut-selftest")
    try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
    let clip = dir.appendingPathComponent("synthetic.mp4")
    let srt = dir.appendingPathComponent("synthetic.srt")
    let vo = dir.appendingPathComponent("voiceover.wav")
    guard makeSyntheticClip(to: clip) else { logLine("SELFTEST FAIL synthetic clip"); return 1 }
    try? ("1\n00:00:00,200 --> 00:00:01,400\nI created my own Skydive for my Mac.\n\n"
        + "2\n00:00:01,500 --> 00:00:02,900\nThis synthetic clip proves ForgeCut works.\n")
        .write(to: srt, atomically: true, encoding: .utf8)
    writeSineWAV(to: vo)
    let job = Job(inputs: [InputSpec(path: clip.path, start: 0, end: 3)],
                  output: dir.appendingPathComponent("out/selftest.mp4").path,
                  header: "I CREATED\nMY OWN SKYDIVE", eyebrow: nil, footer: nil,
                  srt: srt.path, strictCaptions: true,
                  blurSegments: [BlurSpec(start: 1, end: 2, x: 0, y: 640, w: 1080, h: 680)],
                  voiceover: VoiceoverSpec(path: vo.path, mode: "replace",
                                           volume: 1, originalVolume: nil),
                  coverTime: 0.5, qaCount: 6, transcript: false, captionLine: nil,
                  format: "reel", motion: "kinetic", font: "archivo",
                  cameraZoom: nil, engines: nil, voiceClone: nil, avatar: nil)
    guard let result = render(job: job) else { logLine("SELFTEST FAIL render"); return 1 }
    let checks = result.report["checks"] as? [String: Bool] ?? [:]
    var ok = checks.values.allSatisfy { $0 } && (result.report["has_audio"] as? Bool) == true
    // Build6: YouTube 16:9 + kinetic motion + camera zoom + consented
    // voice-clone/avatar disclosure hooks; unconsented clone must refuse.
    var yt = job
    yt.output = dir.appendingPathComponent("out-youtube/selftest-yt.mp4").path
    yt.format = "youtube"; yt.motion = "kinetic"; yt.font = "archivo"
    yt.cameraZoom = 1.10; yt.engines = ["camera", "physics", "bloom", "synth"]
    yt.blurSegments = []
    yt.voiceClone = VoiceCloneSpec(provider: "hook", consent: true,
                                   disclosure: nil)
    yt.avatar = AvatarSpec(provider: "hook", consent: true, disclosure: nil)
    if let ytResult = render(job: yt) {
        let ytChecks = ytResult.report["checks"] as? [String: Bool] ?? [:]
        ok = ok && ytChecks.values.allSatisfy { $0 }
            && (ytResult.report["width"] as? Int) == 1920
            && (ytResult.report["height"] as? Int) == 1080
        logLine("SELFTEST youtube 1920x1080 checks \(ytChecks)")
    } else { ok = false; logLine("SELFTEST FAIL youtube render") }
    var bad = yt
    bad.output = dir.appendingPathComponent("out-bad/selftest-bad.mp4").path
    bad.voiceClone = VoiceCloneSpec(provider: "hook", consent: false,
                                    disclosure: nil)
    if render(job: bad) != nil { ok = false; logLine("SELFTEST FAIL unconsented voiceClone not refused") }
    else { logLine("SELFTEST unconsented voiceClone refused OK") }
    logLine(jsonString(result.report))
    logLine(ok ? "SELFTEST PASS" : "SELFTEST FAIL checks \(checks)")
    return ok ? 0 : 1
}

// MARK: - Restart (relaunch self; queue/CLI/GUI all use this)
func restartSelf() {
    let bundle = Bundle.main.bundlePath
    let p = Process()
    p.executableURL = URL(fileURLWithPath: "/usr/bin/open")
    p.arguments = ["-n", bundle]
    try? p.run()
    DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { NSApp.terminate(nil) }
    // CLI mode has no run loop guarantee: exit after launching.
    Thread.sleep(forTimeInterval: 0.6)
    exit(0)
}

// MARK: - Job queue (Aria-controllable: drop job JSON, read result JSON)
func processQueueOnce(log: (String) -> Void) {
    let fm = FileManager.default
    try? fm.createDirectory(at: QUEUE_DIR, withIntermediateDirectories: true)
    guard let items = try? fm.contentsOfDirectory(at: QUEUE_DIR,
                                                  includingPropertiesForKeys: nil) else { return }
    for item in items where item.pathExtension == "json"
        && !item.lastPathComponent.hasSuffix(".result.json") {
        log("queue job: \(item.lastPathComponent)")
        var result: [String: Any] = ["job": item.lastPathComponent]
        // Instant commands (Himanshu: update instantly on command, restart):
        // {"command":"check-update"} or {"command":"restart"}
        if let data = try? Data(contentsOf: item),
           let obj = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
           let command = obj["command"] as? String {
            if command == "check-update" {
                result["status"] = "done"
                result["update"] = checkUpdate(apply: true)
            } else if command == "restart" {
                result["status"] = "restarting"
                let resultURL = item.deletingPathExtension()
                    .appendingPathExtension("result.json")
                try? jsonString(result).write(to: resultURL, atomically: true,
                                              encoding: .utf8)
                try? fm.moveItem(at: item, to: item.appendingPathExtension("done"))
                log("queue command restart")
                restartSelf()
            } else {
                result["status"] = "failed"
                result["error"] = "unknown command \(command)"
            }
            let resultURL = item.deletingPathExtension()
                .appendingPathExtension("result.json")
            try? jsonString(result).write(to: resultURL, atomically: true,
                                          encoding: .utf8)
            try? fm.moveItem(at: item, to: item.appendingPathExtension(
                result["status"] as? String == "done" ? "done" : "failed"))
            log("queue command \(command): \(result["status"] ?? "?")")
            continue
        }
        if let data = try? Data(contentsOf: item),
           let job = try? JSONDecoder().decode(Job.self, from: data),
           let rendered = render(job: job) {
            result["status"] = "done"; result["report"] = rendered.report
            try? fm.moveItem(at: item, to: item.appendingPathExtension("done"))
        } else {
            result["status"] = "failed"
            try? fm.moveItem(at: item, to: item.appendingPathExtension("failed"))
        }
        let resultURL = item.deletingPathExtension().appendingPathExtension("result.json")
        try? jsonString(result).write(to: resultURL, atomically: true, encoding: .utf8)
        log("queue job \(result["status"] ?? "?"): \(item.lastPathComponent)")
    }
}

// MARK: - Editor GUI (Premiere Pro workspace + CapCut tools, black ink/lime)
// Reference studied 2 Jan 2027: Premiere Editing workspace = Project panel
// (media/bin) + Source Monitor (preview, in/out) left, Program Monitor
// centre, Effect Controls right, multi-track Timeline + Audio Meters
// bottom, workspace bar top. CapCut layer: big preview, tool row,
// captions/effects/export one tap away. Reel-first: 9:16 program stage.
let PANEL = NSColor(red: 0.07, green: 0.07, blue: 0.08, alpha: 1)
let PANEL2 = NSColor(red: 0.11, green: 0.11, blue: 0.12, alpha: 1)
let MUTED = NSColor(red: 0.62, green: 0.64, blue: 0.66, alpha: 1)
let TRACK_V = NSColor(red: 0.16, green: 0.24, blue: 0.07, alpha: 1)
let TRACK_T = NSColor(red: 0.23, green: 0.18, blue: 0.32, alpha: 1)
let TRACK_A = NSColor(red: 0.07, green: 0.20, blue: 0.24, alpha: 1)

func fmtTime(_ s: Double) -> String {
    if !s.isFinite || s < 0 { return "00:00" }
    return String(format: "%02d:%02d", Int(s) / 60, Int(s) % 60)
}
func clipDuration(_ url: URL) -> Double {
    let d = CMTimeGetSeconds(AVURLAsset(url: url).duration)
    return d.isFinite ? d : 0
}

// Multi-track timeline: V2 text/captions, V1 video clips, A1 voiceover,
// A2 original audio. Click ruler/tracks to move the playhead (seek).
final class TimelineView: NSView {
    var clipNames: [String] = []
    var clipDurations: [Double] = []
    var selected = 0
    var playhead: Double = 0
    var hasVoiceover = false
    var onSeek: ((Double) -> Void)?
    override var isFlipped: Bool { true }
    var total: Double { max(30, clipDurations.reduce(0, +)) }
    override func draw(_ dirtyRect: NSRect) {
        PANEL.setFill(); bounds.fill()
        let headerW: CGFloat = 72
        let scale = (bounds.width - headerW - 12) / CGFloat(total)
        // Ruler with 5-second ticks.
        MUTED.setFill()
        var t = 0.0
        while t <= total {
            let x = headerW + CGFloat(t) * scale
            NSRect(x: x, y: 14, width: 1, height: 8).fill()
            let s = fmtTime(t) as NSString
            s.draw(at: NSPoint(x: x + 2, y: 2),
                   withAttributes: [.font: NSFont.systemFont(ofSize: 9),
                                    .foregroundColor: MUTED])
            t += 5
        }
        let tracks: [(String, CGFloat, CGFloat)] = [
            ("V2  TEXT", 26, 32), ("V1  VIDEO", 62, 54),
            ("A1  VOICE", 120, 32), ("A2  AUDIO", 156, 32),
        ]
        for (name, y, h) in tracks {
            PANEL2.setFill(); NSRect(x: 0, y: y, width: headerW - 4, height: h).fill()
            (name as NSString).draw(
                at: NSPoint(x: 8, y: y + h / 2 - 6),
                withAttributes: [.font: NSFont.boldSystemFont(ofSize: 10),
                                 .foregroundColor: WHITE])
            NSColor(white: 0.16, alpha: 1).setFill()
            NSRect(x: headerW, y: y, width: bounds.width - headerW - 8, height: h).fill()
        }
        func clipRect(_ x: CGFloat, _ y: CGFloat, _ w: CGFloat, _ h: CGFloat,
                      _ fill: NSColor, _ label: String, _ sel: Bool) {
            let r = NSRect(x: x, y: y + 2, width: max(24, w - 2), height: h - 4)
            let path = NSBezierPath(roundedRect: r, xRadius: 5, yRadius: 5)
            fill.setFill(); path.fill()
            (sel ? LIME : NSColor(white: 0.35, alpha: 1)).setStroke()
            path.lineWidth = sel ? 2 : 1; path.stroke()
            let text = label as NSString
            text.draw(in: NSRect(x: r.minX + 6, y: r.minY + 4,
                                 width: r.width - 10, height: 16),
                      withAttributes: [.font: NSFont.systemFont(ofSize: 10),
                                       .foregroundColor: WHITE])
        }
        let span = CGFloat(clipDurations.reduce(0, +)) * scale
        if span > 0 {
            clipRect(headerW, 26, span, 32, TRACK_T,
                     "HEADER  •  CAPTIONS  •  FOOTER", false)
            clipRect(headerW, 120, span, 32, TRACK_A,
                     hasVoiceover ? "VOICEOVER (ducked original)" : "VOICEOVER — add in Effect Controls",
                     false)
            clipRect(headerW, 156, span, 32, TRACK_A, "ORIGINAL AUDIO", false)
        }
        var x = headerW
        for (i, name) in clipNames.enumerated() {
            let w = CGFloat(clipDurations[i]) * scale
            clipRect(x, 62, w, 54, TRACK_V,
                     "\(name)  \(fmtTime(clipDurations[i]))", i == selected)
            x += w
        }
        if clipNames.isEmpty {
            ("Timeline empty — select a clip in Project, then Add to Timeline."
                as NSString).draw(
                at: NSPoint(x: headerW + 10, y: 82),
                withAttributes: [.font: NSFont.systemFont(ofSize: 12),
                                 .foregroundColor: MUTED])
        }
        // Playhead.
        let px = headerW + CGFloat(playhead) * scale
        LIME.setFill(); NSRect(x: px, y: 20, width: 2, height: 172).fill()
        let tri = NSBezierPath()
        tri.move(to: NSPoint(x: px - 6, y: 12)); tri.line(to: NSPoint(x: px + 8, y: 12))
        tri.line(to: NSPoint(x: px + 1, y: 22)); tri.close(); tri.fill()
    }
    override func mouseDown(with event: NSEvent) {
        let p = convert(event.locationInWindow, from: nil)
        let headerW: CGFloat = 72
        let scale = (bounds.width - headerW - 12) / CGFloat(total)
        let t = Double(max(0, p.x - headerW) / scale)
        playhead = min(t, total); needsDisplay = true; onSeek?(playhead)
    }
}

// Audio meters: real programme RMS of the loaded clip (scanLevels),
// scale 0/-6/-12/-24/-48 dB, lime target marker at approx -14 LUFS.
final class MeterView: NSView {
    var levelDB: Double = -60
    override var isFlipped: Bool { true }
    override func draw(_ dirtyRect: NSRect) {
        PANEL.setFill(); bounds.fill()
        ("AUDIO" as NSString).draw(
            at: NSPoint(x: 8, y: 6),
            withAttributes: [.font: NSFont.boldSystemFont(ofSize: 10),
                             .foregroundColor: LIME])
        let top: CGFloat = 34, bottom = bounds.height - 34
        let h = bottom - top
        func yFor(_ db: Double) -> CGFloat {
            top + CGFloat((0 - max(-60, min(0, db))) / 60) * h
        }
        for db in [0.0, -6, -12, -24, -48] {
            ("\(Int(db))" as NSString).draw(
                at: NSPoint(x: 34, y: yFor(db) - 5),
                withAttributes: [.font: NSFont.systemFont(ofSize: 8),
                                 .foregroundColor: MUTED])
        }
        for barX in [CGFloat(8), CGFloat(20)] {
            NSColor(white: 0.16, alpha: 1).setFill()
            NSRect(x: barX, y: top, width: 9, height: h).fill()
            let ly = yFor(levelDB)
            let colour = levelDB > -6 ? NSColor.systemRed
                : (levelDB > -12 ? NSColor.systemYellow : NSColor.systemGreen)
            colour.setFill()
            NSRect(x: barX, y: ly, width: 9, height: bottom - ly).fill()
        }
        LIME.setFill()
        NSRect(x: 6, y: yFor(-14), width: 26, height: 2).fill()
        ("-14" as NSString).draw(
            at: NSPoint(x: 34, y: yFor(-14) - 5),
            withAttributes: [.font: NSFont.boldSystemFont(ofSize: 8),
                             .foregroundColor: LIME])
        (levelDB <= -59 ? "RMS —" : String(format: "RMS %.0f", levelDB) as NSString)
            .draw(at: NSPoint(x: 6, y: bottom + 8),
                  withAttributes: [.font: NSFont.systemFont(ofSize: 9),
                                   .foregroundColor: WHITE])
    }
}

final class AppDelegate: NSObject, NSApplicationDelegate,
                         NSTableViewDataSource, NSTableViewDelegate {
    var window: NSWindow!
    var mediaTable: NSTableView!
    var playerView: AVPlayerView!
    var player: AVPlayer?
    var timeObserver: Any?
    var playBtn: NSButton!
    var timeLabel: NSTextField!
    var scrub: NSSlider!
    var sourceLabel: NSTextField!
    var programHeader: NSTextField!
    var captionPreview: NSTextField!
    var selectedLabel: NSTextField!
    var rightTitle: NSTextField!
    var headerField: NSTextField!
    var startField: NSTextField!
    var endField: NSTextField!
    var srtField: NSTextField!
    var blurField: NSTextField!
    var voiceoverField: NSTextField!
    var voModePopup: NSPopUpButton!
    var formatPopup: NSPopUpButton!
    var timeline: TimelineView!
    var meter: MeterView!
    var logView: NSTextView!
    var recordings: [URL] = []
    var timelineClips: [URL] = []
    var sourceClip: URL?
    var queueTimer: Timer?

    func log(_ s: String) {
        DispatchQueue.main.async {
            self.logView.string += s + "\n"
            self.logView.scrollToEndOfDocument(nil)
        }
    }
    func label(_ s: String, size: CGFloat = 12, bold: Bool = false,
               colour: NSColor = WHITE) -> NSTextField {
        let l = NSTextField(labelWithString: s)
        l.font = bold ? NSFont.boldSystemFont(ofSize: size)
                      : NSFont.systemFont(ofSize: size)
        l.textColor = colour
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }
    func field(_ placeholder: String, _ value: String = "") -> NSTextField {
        let f = NSTextField(string: value)
        f.placeholderString = placeholder
        f.translatesAutoresizingMaskIntoConstraints = false
        return f
    }
    func button(_ t: String, _ action: Selector, lime: Bool = false) -> NSButton {
        let b = NSButton(title: t, target: self, action: action)
        b.bezelStyle = .rounded
        b.translatesAutoresizingMaskIntoConstraints = false
        if lime {
            b.wantsLayer = true
            b.layer?.backgroundColor = LIME.cgColor
            b.layer?.cornerRadius = 6
            b.attributedTitle = NSAttributedString(
                string: t, attributes: [.foregroundColor: INK,
                    .font: NSFont.boldSystemFont(ofSize: 13)])
        }
        return b
    }
    func panel() -> NSView {
        let v = NSView()
        v.wantsLayer = true
        v.layer?.backgroundColor = PANEL.cgColor
        v.layer?.borderColor = NSColor(white: 0.18, alpha: 1).cgColor
        v.layer?.borderWidth = 1
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }
    func pin(_ v: NSView, in parent: NSView, top: CGFloat, leading: CGFloat = 12,
             trailing: CGFloat = -12) {
        parent.addSubview(v)
        NSLayoutConstraint.activate([
            v.topAnchor.constraint(equalTo: parent.topAnchor, constant: top),
            v.leadingAnchor.constraint(equalTo: parent.leadingAnchor, constant: leading),
            v.trailingAnchor.constraint(equalTo: parent.trailingAnchor, constant: trailing),
        ])
    }

    func applicationDidFinishLaunching(_ notification: Notification) {
        window = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 1440, height: 900),
                          styleMask: [.titled, .closable, .miniaturizable, .resizable],
                          backing: .buffered, defer: false)
        window.title = "ForgeCut — by ForgeAdda"
        window.minSize = NSSize(width: 1180, height: 760)
        window.center()
        let root = NSView()
        root.wantsLayer = true
        root.layer?.backgroundColor = INK.cgColor
        window.contentView = root

        // Workspace bar (Premiere): Editing / Captions / Effects / Audio / Export
        let topBar = panel(); root.addSubview(topBar)
        let logo = label("FORGECUT", size: 20, bold: true, colour: LIME)
        topBar.addSubview(logo)
        let wsNames = ["Editing", "Captions", "Effects", "Audio", "Export"]
        var wsButtons: [NSButton] = []
        for name in wsNames {
            let b = button(name, #selector(workspaceClicked))
            topBar.addSubview(b); wsButtons.append(b)
        }
        let updateBtn = button("Check update", #selector(checkUpdateClicked))
        let restartBtn = button("Restart", #selector(restartClicked))
        let aboutBtn = button("About", #selector(about))
        let exportBtn = button("Export", #selector(renderClicked), lime: true)
        for b in [updateBtn, restartBtn, aboutBtn, exportBtn] { topBar.addSubview(b) }

        // Left: Source Monitor + Project / Media Bin
        let left = panel(); root.addSubview(left)
        let sourceTitle = label("SOURCE MONITOR", size: 11, bold: true, colour: LIME)
        pin(sourceTitle, in: left, top: 10)
        sourceLabel = label("No clip selected", size: 12, colour: MUTED)
        sourceLabel.lineBreakMode = .byTruncatingMiddle
        pin(sourceLabel, in: left, top: 32)
        startField = field("In (s)", "0")
        endField = field("Out (s, blank = full)", "")
        left.addSubview(startField); left.addSubview(endField)
        let addBtn = button("Add to Timeline  ↓", #selector(addToTimeline), lime: true)
        pin(addBtn, in: left, top: 108)
        let projectTitle = label("PROJECT  •  MEDIA BIN", size: 11, bold: true, colour: LIME)
        pin(projectTitle, in: left, top: 148)
        let refreshBtn = button("Refresh recordings", #selector(refresh))
        pin(refreshBtn, in: left, top: 170)
        mediaTable = NSTableView()
        mediaTable.dataSource = self; mediaTable.delegate = self
        mediaTable.headerView = nil
        mediaTable.backgroundColor = PANEL
        mediaTable.rowHeight = 30
        let col = NSTableColumn(identifier: NSUserInterfaceItemIdentifier("clip"))
        col.width = 268; mediaTable.addTableColumn(col)
        let mediaScroll = NSScrollView()
        mediaScroll.documentView = mediaTable
        mediaScroll.hasVerticalScroller = true
        mediaScroll.translatesAutoresizingMaskIntoConstraints = false
        left.addSubview(mediaScroll)

        // Centre: Program Monitor (9:16 reel stage) + transport
        let centre = panel(); root.addSubview(centre)
        let programTitle = label("PROGRAM MONITOR  •  1080×1920", size: 11,
                                 bold: true, colour: LIME)
        pin(programTitle, in: centre, top: 10)
        playerView = AVPlayerView()
        playerView.controlsStyle = .none
        playerView.videoGravity = .resizeAspect
        playerView.wantsLayer = true
        playerView.layer?.backgroundColor = NSColor.black.cgColor
        playerView.translatesAutoresizingMaskIntoConstraints = false
        centre.addSubview(playerView)
        programHeader = label("I CREATED\nMY OWN SKYDIVE", size: 17, bold: true, colour: INK)
        programHeader.alignment = .center
        programHeader.wantsLayer = true
        programHeader.layer?.backgroundColor = LIME.cgColor
        centre.addSubview(programHeader)
        captionPreview = label("Complete-sentence captions appear here.", size: 12,
                               bold: true, colour: INK)
        captionPreview.alignment = .center
        captionPreview.wantsLayer = true
        captionPreview.layer?.backgroundColor = LIME.cgColor
        captionPreview.layer?.cornerRadius = 6
        centre.addSubview(captionPreview)
        playBtn = button("▶  Play", #selector(playPause), lime: true)
        let backBtn = button("⏮ 5s", #selector(seekBack))
        let fwdBtn = button("5s ⏭", #selector(seekForward))
        timeLabel = label("00:00 / 00:00", size: 12, colour: MUTED)
        scrub = NSSlider(value: 0, minValue: 0, maxValue: 1,
                         target: self, action: #selector(scrubChanged))
        scrub.translatesAutoresizingMaskIntoConstraints = false
        for v in [playBtn!, backBtn, fwdBtn, timeLabel!, scrub!] { centre.addSubview(v) }

        // Right: Effect Controls + Tools/Effects + Export
        let right = panel(); root.addSubview(right)
        rightTitle = label("EFFECT CONTROLS", size: 11, bold: true, colour: LIME)
        pin(rightTitle, in: right, top: 10)
        selectedLabel = label("Selected: —", size: 12, colour: MUTED)
        selectedLabel.lineBreakMode = .byTruncatingMiddle
        pin(selectedLabel, in: right, top: 32)
        headerField = field("Header (use \\n for line break)", "I CREATED\\nMY OWN SKYDIVE")
        headerField.target = self; headerField.action = #selector(headerChanged)
        srtField = field("Captions .srt path (optional)")
        blurField = field("Privacy blur START:END seconds (optional)")
        voiceoverField = field("Voiceover audio path (optional)")
        voModePopup = NSPopUpButton()
        voModePopup.addItems(withTitles: ["replace", "mix"])
        voModePopup.translatesAutoresizingMaskIntoConstraints = false
        let rows: [(String, NSView)] = [
            ("Header / Text", headerField), ("Captions SRT", srtField),
            ("Blur effect", blurField), ("Voiceover", voiceoverField),
            ("Voiceover mode", voModePopup),
        ]
        var y: CGFloat = 62
        for (name, v) in rows {
            pin(label(name, size: 11, colour: MUTED), in: right, top: y)
            pin(v, in: right, top: y + 18)
            y += 52
        }
        pin(label("TOOLS / EFFECTS", size: 11, bold: true, colour: LIME),
            in: right, top: y + 4)
        let toolNames = ["Split at playhead", "Trim In", "Trim Out",
                         "Remove clip", "Privacy blur", "Cover + QA frames"]
        var toolButtons: [NSButton] = []
        for name in toolNames {
            let b = button(name, #selector(toolClicked))
            right.addSubview(b); toolButtons.append(b)
        }
        let exportTitle = label("EXPORT", size: 11, bold: true, colour: LIME)
        right.addSubview(exportTitle)
        formatPopup = NSPopUpButton()
        formatPopup.addItems(withTitles: ["Reel 1080×1920 (9:16)", "Shorts 1080×1920 (9:16)", "YouTube 1920×1080 (16:9)", "Square 1080×1080 (1:1)", "Portrait 1080×1350 (4:5)"])
        formatPopup.translatesAutoresizingMaskIntoConstraints = false
        right.addSubview(formatPopup)
        let renderBtn = button("Render", #selector(renderClicked), lime: true)
        right.addSubview(renderBtn)
        let openBtn = button("Open output folder", #selector(openOutput))
        right.addSubview(openBtn)

        // Bottom: Timeline + Audio Meters + log strip
        let timelinePanel = panel(); root.addSubview(timelinePanel)
        let tlTitle = label("TIMELINE  •  V2 Text   V1 Video   A1 Voice   A2 Audio",
                            size: 11, bold: true, colour: LIME)
        pin(tlTitle, in: timelinePanel, top: 8)
        timeline = TimelineView()
        timeline.translatesAutoresizingMaskIntoConstraints = false
        timeline.onSeek = { [weak self] t in self?.seek(to: t) }
        timelinePanel.addSubview(timeline)
        let meterPanel = panel(); root.addSubview(meterPanel)
        meter = MeterView()
        meter.translatesAutoresizingMaskIntoConstraints = false
        meterPanel.addSubview(meter)
        logView = NSTextView()
        logView.isEditable = false
        logView.backgroundColor = INK
        logView.textColor = WHITE
        logView.font = NSFont.monospacedSystemFont(ofSize: 11, weight: .regular)
        let logScroll = NSScrollView()
        logScroll.documentView = logView
        logScroll.hasVerticalScroller = true
        logScroll.translatesAutoresizingMaskIntoConstraints = false
        root.addSubview(logScroll)

        var c: [NSLayoutConstraint] = [
            topBar.topAnchor.constraint(equalTo: root.topAnchor),
            topBar.leadingAnchor.constraint(equalTo: root.leadingAnchor),
            topBar.trailingAnchor.constraint(equalTo: root.trailingAnchor),
            topBar.heightAnchor.constraint(equalToConstant: 54),
            logo.leadingAnchor.constraint(equalTo: topBar.leadingAnchor, constant: 16),
            logo.centerYAnchor.constraint(equalTo: topBar.centerYAnchor),
            exportBtn.trailingAnchor.constraint(equalTo: topBar.trailingAnchor, constant: -14),
            exportBtn.centerYAnchor.constraint(equalTo: topBar.centerYAnchor),
            exportBtn.widthAnchor.constraint(equalToConstant: 110),
            aboutBtn.trailingAnchor.constraint(equalTo: exportBtn.leadingAnchor, constant: -10),
            aboutBtn.centerYAnchor.constraint(equalTo: topBar.centerYAnchor),
            restartBtn.trailingAnchor.constraint(equalTo: aboutBtn.leadingAnchor, constant: -10),
            restartBtn.centerYAnchor.constraint(equalTo: topBar.centerYAnchor),
            updateBtn.trailingAnchor.constraint(equalTo: restartBtn.leadingAnchor, constant: -10),
            updateBtn.centerYAnchor.constraint(equalTo: topBar.centerYAnchor),
            logScroll.leadingAnchor.constraint(equalTo: root.leadingAnchor, constant: 8),
            logScroll.trailingAnchor.constraint(equalTo: root.trailingAnchor, constant: -8),
            logScroll.bottomAnchor.constraint(equalTo: root.bottomAnchor, constant: -6),
            logScroll.heightAnchor.constraint(equalToConstant: 56),
            timelinePanel.leadingAnchor.constraint(equalTo: root.leadingAnchor, constant: 8),
            timelinePanel.bottomAnchor.constraint(equalTo: logScroll.topAnchor, constant: -6),
            timelinePanel.heightAnchor.constraint(equalToConstant: 232),
            meterPanel.leadingAnchor.constraint(equalTo: timelinePanel.trailingAnchor, constant: 6),
            meterPanel.trailingAnchor.constraint(equalTo: root.trailingAnchor, constant: -8),
            meterPanel.bottomAnchor.constraint(equalTo: timelinePanel.bottomAnchor),
            meterPanel.topAnchor.constraint(equalTo: timelinePanel.topAnchor),
            meterPanel.widthAnchor.constraint(equalToConstant: 76),
            timeline.leadingAnchor.constraint(equalTo: timelinePanel.leadingAnchor, constant: 6),
            timeline.trailingAnchor.constraint(equalTo: timelinePanel.trailingAnchor, constant: -6),
            timeline.topAnchor.constraint(equalTo: timelinePanel.topAnchor, constant: 30),
            timeline.bottomAnchor.constraint(equalTo: timelinePanel.bottomAnchor, constant: -6),
            meter.leadingAnchor.constraint(equalTo: meterPanel.leadingAnchor, constant: 4),
            meter.trailingAnchor.constraint(equalTo: meterPanel.trailingAnchor, constant: -4),
            meter.topAnchor.constraint(equalTo: meterPanel.topAnchor, constant: 4),
            meter.bottomAnchor.constraint(equalTo: meterPanel.bottomAnchor, constant: -4),
            left.topAnchor.constraint(equalTo: topBar.bottomAnchor, constant: 8),
            left.leadingAnchor.constraint(equalTo: root.leadingAnchor, constant: 8),
            left.bottomAnchor.constraint(equalTo: timelinePanel.topAnchor, constant: -8),
            left.widthAnchor.constraint(equalToConstant: 304),
            right.topAnchor.constraint(equalTo: left.topAnchor),
            right.trailingAnchor.constraint(equalTo: root.trailingAnchor, constant: -8),
            right.bottomAnchor.constraint(equalTo: left.bottomAnchor),
            right.widthAnchor.constraint(equalToConstant: 330),
            centre.topAnchor.constraint(equalTo: left.topAnchor),
            centre.leadingAnchor.constraint(equalTo: left.trailingAnchor, constant: 8),
            centre.trailingAnchor.constraint(equalTo: right.leadingAnchor, constant: -8),
            centre.bottomAnchor.constraint(equalTo: left.bottomAnchor),
            startField.topAnchor.constraint(equalTo: left.topAnchor, constant: 62),
            startField.leadingAnchor.constraint(equalTo: left.leadingAnchor, constant: 12),
            startField.widthAnchor.constraint(equalToConstant: 132),
            endField.topAnchor.constraint(equalTo: startField.topAnchor),
            endField.leadingAnchor.constraint(equalTo: startField.trailingAnchor, constant: 10),
            endField.trailingAnchor.constraint(equalTo: left.trailingAnchor, constant: -12),
            mediaScroll.topAnchor.constraint(equalTo: left.topAnchor, constant: 204),
            mediaScroll.leadingAnchor.constraint(equalTo: left.leadingAnchor, constant: 8),
            mediaScroll.trailingAnchor.constraint(equalTo: left.trailingAnchor, constant: -8),
            mediaScroll.bottomAnchor.constraint(equalTo: left.bottomAnchor, constant: -8),
            playerView.topAnchor.constraint(equalTo: centre.topAnchor, constant: 38),
            playerView.centerXAnchor.constraint(equalTo: centre.centerXAnchor),
            playerView.bottomAnchor.constraint(equalTo: centre.bottomAnchor, constant: -64),
            playerView.widthAnchor.constraint(equalTo: playerView.heightAnchor,
                                              multiplier: 0.5625),
            programHeader.topAnchor.constraint(equalTo: playerView.topAnchor, constant: 54),
            programHeader.leadingAnchor.constraint(equalTo: playerView.leadingAnchor),
            programHeader.trailingAnchor.constraint(equalTo: playerView.trailingAnchor),
            programHeader.heightAnchor.constraint(equalToConstant: 54),
            captionPreview.bottomAnchor.constraint(equalTo: playerView.bottomAnchor,
                                                   constant: -36),
            captionPreview.leadingAnchor.constraint(equalTo: playerView.leadingAnchor,
                                                    constant: 18),
            captionPreview.trailingAnchor.constraint(equalTo: playerView.trailingAnchor,
                                                     constant: -18),
            captionPreview.heightAnchor.constraint(equalToConstant: 30),
            scrub.leadingAnchor.constraint(equalTo: centre.leadingAnchor, constant: 16),
            scrub.trailingAnchor.constraint(equalTo: centre.trailingAnchor, constant: -16),
            scrub.bottomAnchor.constraint(equalTo: centre.bottomAnchor, constant: -38),
            backBtn.leadingAnchor.constraint(equalTo: centre.leadingAnchor, constant: 16),
            backBtn.bottomAnchor.constraint(equalTo: centre.bottomAnchor, constant: -8),
            playBtn.leadingAnchor.constraint(equalTo: backBtn.trailingAnchor, constant: 10),
            playBtn.bottomAnchor.constraint(equalTo: backBtn.bottomAnchor),
            playBtn.widthAnchor.constraint(equalToConstant: 110),
            fwdBtn.leadingAnchor.constraint(equalTo: playBtn.trailingAnchor, constant: 10),
            fwdBtn.bottomAnchor.constraint(equalTo: backBtn.bottomAnchor),
            timeLabel.leadingAnchor.constraint(equalTo: fwdBtn.trailingAnchor, constant: 14),
            timeLabel.centerYAnchor.constraint(equalTo: playBtn.centerYAnchor),
        ]
        var prev: NSView = logo
        for b in wsButtons {
            c += [b.leadingAnchor.constraint(equalTo: prev.trailingAnchor, constant: 14),
                  b.centerYAnchor.constraint(equalTo: topBar.centerYAnchor)]
            prev = b
        }
        // Right-panel tool grid (2 columns) + export block under the fields.
        let toolsTop = y + 28
        for (i, b) in toolButtons.enumerated() {
            let colX: CGFloat = i % 2 == 0 ? 12 : 170
            c += [b.topAnchor.constraint(equalTo: right.topAnchor,
                                         constant: toolsTop + CGFloat(i / 2) * 38),
                  b.leadingAnchor.constraint(equalTo: right.leadingAnchor, constant: colX),
                  b.widthAnchor.constraint(equalToConstant: 148)]
        }
        let exportTop = toolsTop + 122
        c += [
            exportTitle.topAnchor.constraint(equalTo: right.topAnchor, constant: exportTop),
            exportTitle.leadingAnchor.constraint(equalTo: right.leadingAnchor, constant: 12),
            formatPopup.topAnchor.constraint(equalTo: right.topAnchor, constant: exportTop + 22),
            formatPopup.leadingAnchor.constraint(equalTo: right.leadingAnchor, constant: 12),
            formatPopup.trailingAnchor.constraint(equalTo: right.trailingAnchor, constant: -12),
            renderBtn.topAnchor.constraint(equalTo: right.topAnchor, constant: exportTop + 58),
            renderBtn.leadingAnchor.constraint(equalTo: right.leadingAnchor, constant: 12),
            renderBtn.trailingAnchor.constraint(equalTo: right.trailingAnchor, constant: -12),
            renderBtn.heightAnchor.constraint(equalToConstant: 38),
            openBtn.topAnchor.constraint(equalTo: renderBtn.bottomAnchor, constant: 10),
            openBtn.leadingAnchor.constraint(equalTo: right.leadingAnchor, constant: 12),
            openBtn.trailingAnchor.constraint(equalTo: right.trailingAnchor, constant: -12),
        ]
        NSLayoutConstraint.activate(c)
        window.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)
        refresh()
        log("ForgeCut ready. Queue: \(QUEUE_DIR.path)")  // version lives in About only
        log("Premiere workspace: Project/Source left, Program centre, Effect Controls right, Timeline + Audio Meters bottom.")
        queueTimer = Timer.scheduledTimer(withTimeInterval: 5, repeats: true) { [weak self] _ in
            DispatchQueue.global(qos: .userInitiated).async {
                processQueueOnce { self?.log($0) }
            }
        }
        // Patch/self-update like Glide: auto check+apply every 30 minutes,
        // auto-restart when updated, plus instant on command.
        Timer.scheduledTimer(withTimeInterval: 1800, repeats: true) { [weak self] _ in
            DispatchQueue.global(qos: .utility).async {
                let r = checkUpdate(apply: true)
                if (r["status"] as? String) == "updated" {
                    self?.log("auto-update applied — restarting ForgeCut…")
                    DispatchQueue.main.async { restartSelf() }
                } else if (r["status"] as? String) != "up_to_date" {
                    self?.log("auto-update: \(jsonString(r))")
                }
            }
        }
    }

    // MARK: Media bin
    func numberOfRows(in tableView: NSTableView) -> Int { recordings.count }
    func tableView(_ tableView: NSTableView, viewFor tableColumn: NSTableColumn?,
                   row: Int) -> NSView? {
        let cell = NSTableCellView()
        let url = recordings[row]
        let t = label("🎬  \(url.lastPathComponent)   \(fmtTime(clipDuration(url)))",
                      size: 11)
        t.lineBreakMode = .byTruncatingMiddle
        cell.addSubview(t)
        NSLayoutConstraint.activate([
            t.leadingAnchor.constraint(equalTo: cell.leadingAnchor, constant: 6),
            t.centerYAnchor.constraint(equalTo: cell.centerYAnchor),
            t.trailingAnchor.constraint(equalTo: cell.trailingAnchor, constant: -6),
        ])
        return cell
    }
    func tableViewSelectionDidChange(_ notification: Notification) {
        let row = mediaTable.selectedRow
        guard row >= 0, row < recordings.count else { return }
        loadSource(recordings[row])
    }
    @objc func refresh() {
        recordings = listRecordings()
        mediaTable.reloadData()
        log("recordings: \(recordings.count) in \(RECORDINGS_DIR.path)")
        if timelineClips.isEmpty, let first = recordings.first {
            sourceClip = first
            timelineClips = [first]
            loadSource(first)
            syncTimeline()
        }
    }
    func loadSource(_ url: URL) {
        sourceClip = url
        sourceLabel.stringValue = "\(url.lastPathComponent)  •  \(fmtTime(clipDuration(url)))"
        selectedLabel.stringValue = "Selected: \(url.lastPathComponent)"
        let item = AVPlayerItem(url: url)
        if let p = player {
            p.replaceCurrentItem(with: item)
        } else {
            player = AVPlayer(playerItem: item)
            playerView.player = player
            timeObserver = player?.addPeriodicTimeObserver(
                forInterval: CMTime(seconds: 0.25, preferredTimescale: 600),
                queue: .main) { [weak self] time in
                guard let self = self else { return }
                let t = CMTimeGetSeconds(time)
                let dur = max(0.1, self.currentDuration())
                self.timeLabel.stringValue = "\(fmtTime(t)) / \(fmtTime(dur))"
                self.scrub.doubleValue = min(1, t / dur)
                self.timeline.playhead = t
                self.timeline.needsDisplay = true
            }
        }
        timeline.playhead = 0
        syncTimeline()
        // Real programme RMS for the audio meters (short clips only).
        if clipDuration(url) <= 300 {
            DispatchQueue.global(qos: .utility).async { [weak self] in
                let levels = scanLevels(AVURLAsset(url: url))
                let db = levels.rms > 0 ? 20 * log10(levels.rms) : -60
                DispatchQueue.main.async {
                    self?.meter.levelDB = db
                    self?.meter.needsDisplay = true
                }
            }
        }
    }
    func currentDuration() -> Double {
        guard let item = player?.currentItem else { return 0 }
        let d = CMTimeGetSeconds(item.duration)
        return d.isFinite ? d : 0
    }
    func syncTimeline() {
        timeline.clipNames = timelineClips.map { $0.lastPathComponent }
        timeline.clipDurations = timelineClips.map { clipDuration($0) }
        timeline.hasVoiceover = !voiceoverField.stringValue.isEmpty
        timeline.needsDisplay = true
    }
    @objc func addToTimeline() {
        guard let clip = sourceClip else { log("Select a clip in Project first."); return }
        timelineClips.append(clip)
        timeline.selected = timelineClips.count - 1
        syncTimeline()
        log("added to V1: \(clip.lastPathComponent) (\(timelineClips.count) clips)")
    }
    // MARK: Transport
    @objc func playPause() {
        guard let p = player else { return }
        if p.rate == 0 { p.play(); playBtn.title = "⏸  Pause" }
        else { p.pause(); playBtn.title = "▶  Play" }
    }
    func seek(to t: Double) {
        player?.seek(to: CMTime(seconds: t, preferredTimescale: 600))
        timeline.playhead = t; timeline.needsDisplay = true
    }
    @objc func seekBack() { seek(to: max(0, timeline.playhead - 5)) }
    @objc func seekForward() { seek(to: timeline.playhead + 5) }
    @objc func scrubChanged() { seek(to: scrub.doubleValue * currentDuration()) }
    @objc func headerChanged() {
        programHeader.stringValue = headerField.stringValue
            .replacingOccurrences(of: "\\n", with: "\n")
    }
    @objc func workspaceClicked(_ sender: NSButton) {
        let name = sender.title
        rightTitle.stringValue = name == "Editing" ? "EFFECT CONTROLS"
            : "\(name.uppercased())  •  EFFECT CONTROLS"
        log("workspace: \(name)")
    }
    @objc func toolClicked(_ sender: NSButton) {
        switch sender.title {
        case "Split at playhead":
            endField.stringValue = String(format: "%.1f", timeline.playhead)
            log("split point set: out = \(endField.stringValue)s (render trims there)")
        case "Trim In":
            startField.stringValue = String(format: "%.1f", timeline.playhead)
            log("trim in = \(startField.stringValue)s")
        case "Trim Out":
            endField.stringValue = String(format: "%.1f", timeline.playhead)
            log("trim out = \(endField.stringValue)s")
        case "Remove clip":
            if !timelineClips.isEmpty {
                let removed = timelineClips.removeLast()
                syncTimeline(); log("removed from V1: \(removed.lastPathComponent)")
            }
        case "Privacy blur":
            if blurField.stringValue.isEmpty {
                blurField.stringValue = "0:\(Int(max(1, timeline.playhead)))"
            }
            log("privacy blur: \(blurField.stringValue) (edit START:END in Effect Controls)")
        default:
            log("cover + QA frames are written on every render.")
        }
    }
    @objc func renderClicked() {
        let clips = timelineClips.isEmpty
            ? (sourceClip.map { [$0] } ?? []) : timelineClips
        guard !clips.isEmpty else { log("No clip on the timeline."); return }
        let start = Double(startField.stringValue) ?? 0
        let end = Double(endField.stringValue)
        var blurs: [BlurSpec]? = nil
        let blurText = blurField.stringValue.trimmingCharacters(in: .whitespaces)
        if !blurText.isEmpty {
            let p = blurText.split(separator: ":").compactMap { Double($0) }
            if p.count == 2 { blurs = [BlurSpec(start: p[0], end: p[1],
                                                x: nil, y: nil, w: nil, h: nil)] }
        }
        let voPath = voiceoverField.stringValue.trimmingCharacters(in: .whitespaces)
        let stamp = ISO8601DateFormatter().string(from: Date())
            .replacingOccurrences(of: ":", with: "-")
        let outDir = RECORDINGS_DIR.appendingPathComponent("ForgeCut/out-\(stamp)")
        let inputs = clips.enumerated().map { i, url in
            InputSpec(path: url.path, start: i == 0 ? start : 0,
                      end: i == 0 ? end : nil)
        }
        let job = Job(
            inputs: inputs,
            output: outDir.appendingPathComponent("forgecut.mp4").path,
            header: headerField.stringValue, eyebrow: nil, footer: nil,
            srt: srtField.stringValue.isEmpty ? nil : srtField.stringValue,
            strictCaptions: true, blurSegments: blurs,
            voiceover: voPath.isEmpty ? nil : VoiceoverSpec(
                path: voPath, mode: voModePopup.titleOfSelectedItem,
                volume: 1, originalVolume: 0.25),
            coverTime: 1, qaCount: 6, transcript: true, captionLine: nil,
            format: ["reel", "shorts", "youtube", "square", "portrait45"]
                [min(4, max(0, formatPopup.indexOfSelectedItem))],
            motion: "kinetic", font: "archivo", cameraZoom: nil,
            engines: ["camera", "motion"], voiceClone: nil, avatar: nil)
        log("exporting \(clips.count) clip(s) \(formatPopup.titleOfSelectedItem ?? "Reel") …")
        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            if let result = render(job: job) {
                self?.log("DONE: \(result.output.path)")
                self?.log(jsonString(result.report))
            } else {
                self?.log("RENDER FAILED — see log above.")
            }
        }
    }
    @objc func openOutput() {
        NSWorkspace.shared.open(RECORDINGS_DIR.appendingPathComponent("ForgeCut"))
    }
    @objc func checkUpdateClicked() {
        DispatchQueue.global().async { [weak self] in
            let r = checkUpdate(apply: true)
            self?.log("update: \(jsonString(r))")
            if (r["status"] as? String) == "updated" {
                self?.log("update applied — restarting ForgeCut…")
                DispatchQueue.main.async { restartSelf() }
            }
        }
    }
    @objc func restartClicked() {
        log("restarting ForgeCut…")
        restartSelf()
    }
    @objc func about() {
        let alert = NSAlert()
        alert.messageText = "ForgeCut v\(FC_VERSION) (build \(FC_BUILD))"
        alert.informativeText = "ForgeAdda's own Mac video editor. Premiere-style "
            + "workspace (Project/Source, Program Monitor, Effect Controls, "
            + "multi-track Timeline, Audio Meters) with CapCut-style tools. "
            + "Local files only, black ink/lime template, header y=300, "
            + "complete-sentence captions, privacy blur, voiceover, "
            + "cover + QA contact sheet. Formats: Reel/Shorts 9:16, YouTube 16:9, Square 1:1, Portrait 4:5. Motion: kinetic/spring-pop/slide-up/fade/wipe."
        alert.runModal()
    }
}


// MARK: - CLI entry
let args = Array(CommandLine.arguments.dropFirst())
if args.isEmpty {
    let app = NSApplication.shared
    let delegate = AppDelegate()
    app.delegate = delegate
    app.setActivationPolicy(.regular)
    app.run()
} else {
    switch args[0] {
    case "--version", "version":
        logLine(jsonString(["app": "ForgeCut", "version": FC_VERSION, "build": FC_BUILD]))
    case "--list", "list":
        logLine(jsonString(listRecordings().map { probeDict($0) }))
    case "--probe", "probe":
        guard args.count >= 2 else { fail("usage: --probe <file>") }
        logLine(jsonString(probeDict(expand(args[1]))))
    case "--render", "render":
        guard args.count >= 2 else { fail("usage: --render <job.json>") }
        let url = expand(args[1])
        guard let data = try? Data(contentsOf: url),
              let job = try? JSONDecoder().decode(Job.self, from: data) else {
            fail("cannot decode job JSON \(url.path)")
        }
        if let result = render(job: job) {
            logLine(jsonString(result.report))
        } else { fail("render failed") }
    case "--transcribe", "transcribe":
        guard args.count >= 2 else { fail("usage: --transcribe <file> [out.txt]") }
        let file = expand(args[1])
        let out = args.count >= 3 ? expand(args[2])
            : file.deletingPathExtension().appendingPathExtension("transcript.txt")
        if transcribe(file: file, to: out, requestAuth: true) {
            logLine(jsonString(["status": "done", "transcript": out.path]))
        } else {
            try? "[transcript pending: Speech Recognition not authorised for ForgeCut]\n"
                .write(to: out, atomically: true, encoding: .utf8)
            logLine(jsonString(["status": "pending", "transcript": out.path]))
            exit(2)
        }
    case "--check-update", "check-update":
        logLine(jsonString(checkUpdate(apply: args.contains("--apply"))))
    case "--restart", "restart":
        logLine(jsonString(["status": "restarting"]))
        restartSelf()
    case "--queue-once", "queue-once":
        processQueueOnce { logLine($0) }
    case "--selftest", "selftest":
        exit(selftest())
    default:
        fail("unknown command \(args[0]); use --version|--list|--probe|--render|--transcribe|--check-update|--restart|--queue-once|--selftest, or no args for GUI")
    }
}
