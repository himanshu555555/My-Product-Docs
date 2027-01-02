// ForgeCut v1.0.3 (build 4) — ForgeAdda's own Mac video editor.
// Native Swift + AVFoundation only. No ffmpeg, no Instagram Edits, no
// accounts, no uploads: edits Glide recordings locally on Himanshu's Mac.
//
// Modes:
//   GUI (default)            simple window + job-queue watcher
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
import QuartzCore
import AVFoundation
import CoreImage
import CryptoKit
import Speech

let FC_VERSION = "1.0.3"
let FC_BUILD = 4
let CANVAS_W: CGFloat = 1080
let CANVAS_H: CGFloat = 1920
let HEADER_Y_TOP: CGFloat = 300          // requirement: y >= 300
let HEADER_H: CGFloat = 300
let STAGE_Y_TOP: CGFloat = 640
let STAGE_H: CGFloat = 680
let FOOTER_Y_TOP: CGFloat = 1820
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
func stageTransform(track: AVAssetTrack) -> CGAffineTransform {
    let rect = CGRect(origin: .zero, size: track.naturalSize)
        .applying(track.preferredTransform)
    let w = abs(rect.width), h = abs(rect.height)
    guard w > 0, h > 0 else { return .identity }
    let scale = min(CANVAS_W / w, STAGE_H / h)
    let tx = (CANVAS_W - w * scale) / 2 - rect.origin.x * scale
    let ty = STAGE_Y_TOP + (STAGE_H - h * scale) / 2 - rect.origin.y * scale
    return track.preferredTransform
        .concatenating(CGAffineTransform(scaleX: scale, y: scale))
        .concatenating(CGAffineTransform(translationX: tx, y: ty))
}

// MARK: - Overlay layers (CALayer origin is bottom-left: y = H - yTop - h)
func layerY(_ yTop: CGFloat, _ h: CGFloat) -> CGFloat { CANVAS_H - yTop - h }
func textLayer(_ text: String, size: CGFloat, color: NSColor, bold: Bool = true,
               frame: CGRect, align: CATextLayerAlignmentMode = .center) -> CATextLayer {
    let l = CATextLayer()
    l.string = text
    l.font = CTFontCreateWithName((bold ? "Helvetica-Bold" : "Helvetica") as CFString,
                                  size, nil)
    l.fontSize = size
    l.foregroundColor = color.cgColor
    l.alignmentMode = align
    l.isWrapped = true
    l.contentsScale = 2
    l.frame = frame
    return l
}
func overlayLayer(job: Job, cues: [Cue]) -> CALayer {
    let parent = CALayer()
    parent.frame = CGRect(x: 0, y: 0, width: CANVAS_W, height: CANVAS_H)
    parent.isGeometryFlipped = false
    // Ink background everywhere the stage video does not cover.
    let bg = CALayer()
    bg.frame = parent.frame; bg.backgroundColor = INK.cgColor
    parent.addSublayer(bg)
    // Lime header band, top edge exactly y=300.
    let band = CALayer()
    band.frame = CGRect(x: 0, y: layerY(HEADER_Y_TOP, HEADER_H),
                        width: CANVAS_W, height: HEADER_H)
    band.backgroundColor = LIME.cgColor
    parent.addSublayer(band)
    let eyebrow = job.eyebrow ?? "HYPE X-RAY"
    parent.addSublayer(textLayer(eyebrow, size: 34, color: INK, frame: CGRect(
        x: 40, y: layerY(HEADER_Y_TOP + 26, 44), width: CANVAS_W - 80, height: 44)))
    let header = (job.header ?? "I CREATED\nMY OWN SKYDIVE")
        .replacingOccurrences(of: "\\n", with: "\n")
    parent.addSublayer(textLayer(header, size: 88, color: INK, frame: CGRect(
        x: 40, y: layerY(HEADER_Y_TOP + 82, 208), width: CANVAS_W - 80, height: 208)))
    // Footer band + lime edge + footer text.
    let foot = CALayer()
    foot.frame = CGRect(x: 0, y: layerY(FOOTER_Y_TOP, CANVAS_H - FOOTER_Y_TOP),
                        width: CANVAS_W, height: CANVAS_H - FOOTER_Y_TOP)
    foot.backgroundColor = INK.cgColor
    parent.addSublayer(foot)
    let edge = CALayer()
    edge.frame = CGRect(x: 0, y: layerY(FOOTER_Y_TOP, CANVAS_H - FOOTER_Y_TOP),
                        width: 18, height: CANVAS_H - FOOTER_Y_TOP)
    edge.backgroundColor = LIME.cgColor
    parent.addSublayer(edge)
    parent.addSublayer(textLayer(job.footer ?? "HYPE X-RAY  —  PROOF, NOT HYPE",
                                 size: 36, color: WHITE, frame: CGRect(
        x: 40, y: layerY(FOOTER_Y_TOP + 30, 48), width: CANVAS_W - 80, height: 48)))
    // Burned captions: ink text on lime box, bottom-centred, 300px above
    // the bottom edge (clear of footer), timed per cue.
    for cue in cues {
        let lines = max(1, cue.text.split(separator: "\n").count)
        let h: CGFloat = CGFloat(lines) * 68 + 28
        let l = textLayer(cue.text, size: 54, color: INK, frame: CGRect(
            x: 80, y: 300, width: CANVAS_W - 160, height: h))
        l.backgroundColor = LIME.cgColor
        l.cornerRadius = 14
        l.beginTime = AVCoreAnimationBeginTimeAtZero + cue.start
        l.duration = max(0.1, cue.end - cue.start)
        l.fillMode = .removed
        parent.addSublayer(l)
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
    vc1.renderSize = CGSize(width: CANVAS_W, height: CANVAS_H)
    vc1.frameDuration = CMTime(value: 1, timescale: 30)
    let inst1 = AVMutableVideoCompositionInstruction()
    inst1.backgroundColor = INK.cgColor
    inst1.timeRange = CMTimeRange(start: .zero, duration: cursor)
    let li1 = AVMutableVideoCompositionLayerInstruction(assetTrack: vTrack)
    if let fvt = firstVideoTrack { li1.setTransform(stageTransform(track: fvt), at: .zero) }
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
                let w = b.w ?? Double(CANVAS_W), h = b.h ?? Double(CANVAS_H)
                let rect = CGRect(x: x, y: Double(CANVAS_H) - yTop - h, width: w, height: h)
                let cropped = img.cropped(to: rect)
                    .applyingFilter("CIGaussianBlur", parameters: [kCIInputRadiusKey: 28])
                    .cropped(to: rect)
                img = cropped.composited(over: img)
            }
            request.finish(with: img, context: nil)
        })
        vc2.renderSize = CGSize(width: CANVAS_W, height: CANVAS_H)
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
    vc3.renderSize = CGSize(width: CANVAS_W, height: CANVAS_H)
    vc3.frameDuration = CMTime(value: 1, timescale: 30)
    let inst3 = AVMutableVideoCompositionInstruction()
    inst3.backgroundColor = INK.cgColor
    inst3.timeRange = fullRange
    inst3.layerInstructions = [AVMutableVideoCompositionLayerInstruction(assetTrack: v3)]
    vc3.instructions = [inst3]
    let videoLayer = CALayer()
    videoLayer.frame = CGRect(x: 0, y: 0, width: CANVAS_W, height: CANVAS_H)
    // AVVideoCompositionCoreAnimationTool(postProcessingAsVideoLayer:in:)
    // requires the video layer inside the animation layer tree. Insert it
    // directly above overlayLayer's ink background (sublayer 0) and below
    // header/captions/footer, so the stage shows and overlays sit on top.
    let overlay = overlayLayer(job: job, cues: cues)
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
    gen.maximumSize = CGSize(width: CANVAS_W, height: CANVAS_H)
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
    let tileW: CGFloat = 360, tileH: CGFloat = 640, pad: CGFloat = 8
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
        "header": ["text": job.header ?? "I CREATED\nMY OWN SKYDIVE",
                   "band_top_y": Int(HEADER_Y_TOP), "band_height": Int(HEADER_H)],
        "stage": ["y": Int(STAGE_Y_TOP), "h": Int(STAGE_H)],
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
            "1080x1920": (probe["width"] as? Int) == 1080 && (probe["height"] as? Int) == 1920,
            "header_y_gte_300": HEADER_Y_TOP >= 300,
            "duration_positive": outDur > 0,
            "cover_exists": fm.fileExists(atPath: coverURL.path),
            "contact_sheet_exists": fm.fileExists(
                atPath: qaDir.appendingPathComponent("contact-sheet.jpg").path),
        ],
    ]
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
                  coverTime: 0.5, qaCount: 6, transcript: false, captionLine: nil)
    guard let result = render(job: job) else { logLine("SELFTEST FAIL render"); return 1 }
    let checks = result.report["checks"] as? [String: Bool] ?? [:]
    let ok = checks.values.allSatisfy { $0 } && (result.report["has_audio"] as? Bool) == true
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

// MARK: - Simple GUI
final class AppDelegate: NSObject, NSApplicationDelegate {
    var window: NSWindow!
    var recordingPopup: NSPopUpButton!
    var headerField: NSTextField!
    var startField: NSTextField!
    var endField: NSTextField!
    var srtField: NSTextField!
    var blurField: NSTextField!
    var voiceoverField: NSTextField!
    var voModePopup: NSPopUpButton!
    var logView: NSTextView!
    var recordings: [URL] = []
    var queueTimer: Timer?

    func log(_ s: String) {
        DispatchQueue.main.async {
            self.logView.string += s + "\n"
            self.logView.scrollToEndOfDocument(nil)
        }
    }
    func field(_ placeholder: String, _ value: String = "") -> NSTextField {
        let f = NSTextField(string: value)
        f.placeholderString = placeholder
        f.translatesAutoresizingMaskIntoConstraints = false
        return f
    }
    func label(_ s: String) -> NSTextField {
        let l = NSTextField(labelWithString: s)
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }
    func applicationDidFinishLaunching(_ notification: Notification) {
        window = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 980, height: 700),
                          styleMask: [.titled, .closable, .miniaturizable, .resizable],
                          backing: .buffered, defer: false)
        window.title = "ForgeCut — by ForgeAdda"
        window.center()
        let root = NSView()
        window.contentView = root
        root.wantsLayer = true
        root.layer?.backgroundColor = INK.cgColor

        let title = label("FORGECUT")
        title.font = NSFont.boldSystemFont(ofSize: 28)
        title.textColor = LIME
        let sub = label("ForgeAdda video editor — local Glide recordings, black template, proof not hype.")
        sub.textColor = WHITE
        recordingPopup = NSPopUpButton()
        recordingPopup.translatesAutoresizingMaskIntoConstraints = false
        headerField = field("Header (use \\n for line break)", "I CREATED\\nMY OWN SKYDIVE")
        startField = field("Start s", "0")
        endField = field("End s (blank = full)", "")
        srtField = field("Captions .srt path (optional)")
        blurField = field("Privacy blur START:END seconds (optional)")
        voiceoverField = field("Voiceover audio path (optional)")
        voModePopup = NSPopUpButton()
        voModePopup.addItems(withTitles: ["replace", "mix"])
        voModePopup.translatesAutoresizingMaskIntoConstraints = false
        logView = NSTextView()
        logView.isEditable = false
        logView.backgroundColor = INK
        logView.textColor = WHITE
        let scroll = NSScrollView()
        scroll.documentView = logView
        scroll.hasVerticalScroller = true
        scroll.translatesAutoresizingMaskIntoConstraints = false

        func button(_ t: String, _ action: Selector) -> NSButton {
            let b = NSButton(title: t, target: self, action: action)
            b.translatesAutoresizingMaskIntoConstraints = false
            return b
        }
        let refreshBtn = button("Refresh recordings", #selector(refresh))
        let renderBtn = button("Render 1080×1920", #selector(renderClicked))
        let openBtn = button("Open output folder", #selector(openOutput))
        let updateBtn = button("Check update", #selector(checkUpdateClicked))
        let aboutBtn = button("About", #selector(about))
        let restartBtn = button("Restart", #selector(restartClicked))

        let rows: [(String, NSView)] = [
            ("Recording", recordingPopup), ("Header", headerField),
            ("Start (s)", startField), ("End (s)", endField),
            ("Captions SRT", srtField), ("Blur START:END", blurField),
            ("Voiceover", voiceoverField), ("Voiceover mode", voModePopup),
        ]
        var views: [NSView] = [title, sub, refreshBtn, renderBtn, openBtn,
                               updateBtn, aboutBtn, restartBtn, scroll]
        for (name, v) in rows { views.append(label(name)); views.append(v) }
        for v in views { root.addSubview(v) }
        for v in views where v !== scroll {
            if let tf = v as? NSTextField, tf.isEditable == false, v !== title, v !== sub {
                tf.textColor = WHITE
            }
        }
        var constraints: [NSLayoutConstraint] = [
            title.topAnchor.constraint(equalTo: root.topAnchor, constant: 16),
            title.leadingAnchor.constraint(equalTo: root.leadingAnchor, constant: 20),
            sub.topAnchor.constraint(equalTo: title.bottomAnchor, constant: 4),
            sub.leadingAnchor.constraint(equalTo: root.leadingAnchor, constant: 20),
            scroll.leadingAnchor.constraint(equalTo: root.leadingAnchor, constant: 20),
            scroll.trailingAnchor.constraint(equalTo: root.trailingAnchor, constant: -20),
            scroll.bottomAnchor.constraint(equalTo: root.bottomAnchor, constant: -16),
            scroll.heightAnchor.constraint(equalToConstant: 190),
            refreshBtn.leadingAnchor.constraint(equalTo: root.leadingAnchor, constant: 20),
            renderBtn.leadingAnchor.constraint(equalTo: refreshBtn.trailingAnchor, constant: 10),
            openBtn.leadingAnchor.constraint(equalTo: renderBtn.trailingAnchor, constant: 10),
            updateBtn.leadingAnchor.constraint(equalTo: openBtn.trailingAnchor, constant: 10),
            aboutBtn.leadingAnchor.constraint(equalTo: updateBtn.trailingAnchor, constant: 10),
            refreshBtn.bottomAnchor.constraint(equalTo: scroll.topAnchor, constant: -12),
            renderBtn.bottomAnchor.constraint(equalTo: scroll.topAnchor, constant: -12),
            openBtn.bottomAnchor.constraint(equalTo: scroll.topAnchor, constant: -12),
            updateBtn.bottomAnchor.constraint(equalTo: scroll.topAnchor, constant: -12),
            aboutBtn.bottomAnchor.constraint(equalTo: scroll.topAnchor, constant: -12),
            restartBtn.leadingAnchor.constraint(equalTo: aboutBtn.trailingAnchor, constant: 10),
            restartBtn.bottomAnchor.constraint(equalTo: scroll.topAnchor, constant: -12),
        ]
        var top = sub.bottomAnchor
        for (name, v) in rows {
            let l = views.first { ($0 as? NSTextField)?.stringValue == name }!
            constraints += [
                l.topAnchor.constraint(equalTo: top, constant: 12),
                l.leadingAnchor.constraint(equalTo: root.leadingAnchor, constant: 20),
                l.widthAnchor.constraint(equalToConstant: 150),
                v.centerYAnchor.constraint(equalTo: l.centerYAnchor),
                v.leadingAnchor.constraint(equalTo: l.trailingAnchor, constant: 10),
                v.trailingAnchor.constraint(equalTo: root.trailingAnchor, constant: -20),
            ]
            top = l.bottomAnchor
        }
        NSLayoutConstraint.activate(constraints)
        window.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)
        refresh()
        log("ForgeCut ready. Queue: \(QUEUE_DIR.path)")  // version lives in About only
        log("Drop a job .json there and Aria can render without touching this window.")
        queueTimer = Timer.scheduledTimer(withTimeInterval: 5, repeats: true) { [weak self] _ in
            DispatchQueue.global(qos: .userInitiated).async {
                processQueueOnce { self?.log($0) }
            }
        }
        // Patch/self-update like Glide: auto check+apply every 30 minutes,
        // plus instant on command (queue {"command":"check-update"} / CLI).
        Timer.scheduledTimer(withTimeInterval: 1800, repeats: true) { [weak self] _ in
            DispatchQueue.global(qos: .utility).async {
                let r = checkUpdate(apply: true)
                if (r["status"] as? String) != "up_to_date" {
                    self?.log("auto-update: \(jsonString(r))")
                }
            }
        }
    }
    @objc func refresh() {
        recordings = listRecordings()
        recordingPopup.removeAllItems()
        if recordings.isEmpty {
            recordingPopup.addItem(withTitle: "No MP4s in ~/Movies/Glide Recordings")
        } else {
            recordingPopup.addItems(withTitles: recordings.map { $0.lastPathComponent })
        }
        log("recordings: \(recordings.count) in \(RECORDINGS_DIR.path)")
    }
    @objc func renderClicked() {
        guard !recordings.isEmpty,
              recordingPopup.indexOfSelectedItem < recordings.count else {
            log("No recording selected."); return
        }
        let input = recordings[recordingPopup.indexOfSelectedItem]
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
        let job = Job(
            inputs: [InputSpec(path: input.path, start: start, end: end)],
            output: outDir.appendingPathComponent("forgecut.mp4").path,
            header: headerField.stringValue, eyebrow: nil, footer: nil,
            srt: srtField.stringValue.isEmpty ? nil : srtField.stringValue,
            strictCaptions: true, blurSegments: blurs,
            voiceover: voPath.isEmpty ? nil : VoiceoverSpec(
                path: voPath, mode: voModePopup.titleOfSelectedItem,
                volume: 1, originalVolume: 0.25),
            coverTime: 1, qaCount: 6, transcript: true, captionLine: nil)
        log("rendering \(input.lastPathComponent) …")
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
        }
    }
    @objc func restartClicked() {
        log("restarting ForgeCut…")
        restartSelf()
    }
    @objc func about() {
        let alert = NSAlert()
        alert.messageText = "ForgeCut v\(FC_VERSION) (build \(FC_BUILD))"
        alert.informativeText = "ForgeAdda's own Mac video editor. Local files only, "
            + "black ink/lime template, header y=300, complete-sentence captions, "
            + "privacy blur, voiceover, cover + QA contact sheet, 1080×1920 export."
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
