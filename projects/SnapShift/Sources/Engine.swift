import Foundation
import CoreGraphics
import ImageIO
import UniformTypeIdentifiers
import Vision
import CryptoKit
import Darwin

struct ConversionReport: Codable {
    let input: String
    let output: String
    let format: String
    let reason: String
    let textRegions: Int
    let flatFraction: Double
    let colorBins: Int
    let inputSHA256: String
    let outputSHA256: String
    let toneMapping: String
}
struct ImageChoice {
    let photo: Bool
    let text: Int
    let flat: Double
    let colors: Int
}
enum FrameEngine {
    static func failure(_ message: String) -> NSError { NSError(domain: "SnapShift", code: 1, userInfo: [NSLocalizedDescriptionKey: message]) }
    static func sha(_ data: Data) -> String { SHA256.hash(data: data).map { String(format: "%02x", $0) }.joined() }
    static func stamp(_ url: URL) throws -> String {
        let a = try FileManager.default.attributesOfItem(atPath: url.path)
        guard a[.type] as? FileAttributeType == .typeRegular else { throw failure("Nur reguläre Dateien sind erlaubt.") }
        return "\(a[.size]!)|\(a[.modificationDate]!)|\(a[.systemFileNumber]!)"
    }
    static func choose(_ image: CGImage) throws -> ImageChoice {
        let request = VNRecognizeTextRequest()
        request.recognitionLevel = .fast
        request.usesLanguageCorrection = false
        try VNImageRequestHandler(cgImage: image).perform([request])
        let regions = request.results?.filter { $0.confidence >= 0.35 && $0.boundingBox.width > 0.012 }.count ?? 0
        let width = image.width, height = image.height
        var pixels = [UInt8](repeating: 0, count: width * height * 4)
        try pixels.withUnsafeMutableBytes { bytes in
            guard let context = CGContext(data: bytes.baseAddress, width: width, height: height, bitsPerComponent: 8, bytesPerRow: width * 4, space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else { throw failure("Bildanalyse nicht verfügbar.") }
            context.draw(image, in: CGRect(x: 0, y: 0, width: width, height: height))
        }
        var colors = Set<Int>(), flat = 0, samples = 0
        if width > 1 && height > 1 {
            for y in stride(from: 0, to: height, by: 2) {
                for x in stride(from: 0, to: width - 1, by: 2) {
                    let i = (y * width + x) * 4
                    colors.insert((Int(pixels[i] >> 3) << 10) | (Int(pixels[i+1] >> 3) << 5) | Int(pixels[i+2] >> 3))
                    let difference = (0..<3).map { abs(Int(pixels[i+$0]) - Int(pixels[i+4+$0])) }.max()!
                    if difference <= 4 { flat += 1 }
                    samples += 1
                }
            }
        }
        let fraction = Double(flat) / Double(max(1, samples))
        // Conservative: uncertain, flat or text-containing images stay PNG.
        return ImageChoice(photo: regions == 0 && fraction < 0.35 && colors.count > 2200, text: regions, flat: fraction, colors: colors.count)
    }
    static func encode(_ image: CGImage, type: CFString, orientation: Int) throws -> Data {
        let data = NSMutableData()
        guard let destination = CGImageDestinationCreateWithData(data, type, 1, nil) else { throw failure("Ausgabeformat nicht verfügbar.") }
        var properties: [CFString: Any] = [kCGImagePropertyOrientation: orientation]
        if type == UTType.jpeg.identifier as CFString { properties[kCGImageDestinationLossyCompressionQuality] = 0.92 }
        CGImageDestinationAddImage(destination, image, properties as CFDictionary)
        guard CGImageDestinationFinalize(destination) else { throw failure("Bild konnte nicht gespeichert werden.") }
        return data as Data
    }
    static func convert(_ url: URL, root: URL, support: URL, wait: Bool = true) throws -> ConversionReport? {
        let fm = FileManager.default
        guard ["heic", "heif"].contains(url.pathExtension.lowercased()) else { return nil }
        let values = try url.resourceValues(forKeys: [.isRegularFileKey, .isSymbolicLinkKey])
        guard values.isRegularFile == true, values.isSymbolicLink != true,
              url.deletingLastPathComponent().resolvingSymlinksInPath() == root.resolvingSymlinksInPath() else { throw failure("Nur HEIC-/HEIF-Dateien direkt im gewählten Ordner sind erlaubt.") }
        try fm.createDirectory(at: support, withIntermediateDirectories: true)
        let locks = support.appendingPathComponent("locks")
        try fm.createDirectory(at: locks, withIntermediateDirectories: true)
        let lockURL = locks.appendingPathComponent(sha(Data(url.path.utf8)))
        let fd = open(lockURL.path, O_CREAT | O_RDWR, mode_t(0o600))
        guard fd >= 0 else { throw failure("Dateisperre konnte nicht geöffnet werden.") }
        defer { close(fd) }
        guard flock(fd, LOCK_EX | LOCK_NB) == 0 else { return nil }
        defer { flock(fd, LOCK_UN) }
        let queueFD = open(support.appendingPathComponent("conversion.lock").path, O_CREAT | O_RDWR, mode_t(0o600))
        guard queueFD >= 0 else { throw failure("Die lokale Warteschlange ist nicht verfügbar.") }
        defer { close(queueFD) }
        guard flock(queueFD, LOCK_EX) == 0 else { throw failure("Die lokale Warteschlange konnte nicht gesperrt werden.") }
        defer { flock(queueFD, LOCK_UN) }
        if wait {
            var previous = "", stable = 0
            for _ in 0..<60 {
                let current = try stamp(url)
                stable = current == previous ? stable + 1 : 0
                if stable >= 3 { break }
                previous = current
                Thread.sleep(forTimeInterval: 1)
            }
            guard stable >= 3 else { throw failure("Die Datei wird noch geschrieben. Bitte später erneut versuchen.") }
        }
        let before = try stamp(url)
        let size = (try FileManager.default.attributesOfItem(atPath: url.path)[.size] as? NSNumber)?.intValue ?? 0
        guard size > 0 && size <= 256 * 1024 * 1024 else { throw failure("Die Datei ist leer oder zu groß für die automatische Verarbeitung.") }
        let data = try Data(contentsOf: url)
        guard data.count <= 256 * 1024 * 1024 else { throw failure("Das Bild ist zu groß für die automatische Verarbeitung.") }
        let inputHash = sha(data)
        let receiptURL = support.appendingPathComponent(sha(Data(url.path.utf8)) + ".json")
        if let prior = try? JSONDecoder().decode(ConversionReport.self, from: Data(contentsOf: receiptURL)), prior.inputSHA256 == inputHash {
            let previous = root.appendingPathComponent(URL(fileURLWithPath: prior.output).lastPathComponent)
            if let existing = try? Data(contentsOf: previous), sha(existing) == prior.outputSHA256 { return prior }
        }
        guard let source = CGImageSourceCreateWithData(data as CFData, nil), CGImageSourceGetCount(source) == 1,
              let type = CGImageSourceGetType(source), let sourceType = UTType(type as String), sourceType.conforms(to: .heic) || sourceType.conforms(to: .heif) else { throw failure("Keine unterstützte einzelne HEIC-/HEIF-Aufnahme.") }
        let props = CGImageSourceCopyPropertiesAtIndex(source, 0, nil) as? [CFString: Any] ?? [:]
        let width = (props[kCGImagePropertyPixelWidth] as? NSNumber)?.intValue ?? 0
        let height = (props[kCGImagePropertyPixelHeight] as? NSNumber)?.intValue ?? 0
        guard width > 0, height > 0, width <= 16000, height <= 16000, width * height <= 40_000_000 else { throw failure("Bildabmessungen außerhalb des automatischen Limits.") }
        let orientation = (props[kCGImagePropertyOrientation] as? NSNumber)?.intValue ?? 1
        let options: [CFString: Any] = [kCGImageSourceDecodeRequest: kCGImageSourceDecodeToSDR, kCGImageSourceShouldCacheImmediately: true]
        guard let decoded = CGImageSourceCreateImageAtIndex(source, 0, options as CFDictionary),
              let context = CGContext(data: nil, width: decoded.width, height: decoded.height, bitsPerComponent: 8, bytesPerRow: 0, space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else { throw failure("Die Aufnahme konnte nicht nach SDR dekodiert werden.") }
        context.draw(decoded, in: CGRect(x: 0, y: 0, width: decoded.width, height: decoded.height))
        guard let image = context.makeImage() else { throw failure("SDR-Bild konnte nicht erstellt werden.") }
        var thumbnailOptions = options
        thumbnailOptions[kCGImageSourceCreateThumbnailFromImageAlways] = true
        thumbnailOptions[kCGImageSourceCreateThumbnailWithTransform] = true
        thumbnailOptions[kCGImageSourceThumbnailMaxPixelSize] = 768
        guard let thumb = CGImageSourceCreateThumbnailAtIndex(source, 0, thumbnailOptions as CFDictionary) else { throw failure("Vorschaubild nicht lesbar.") }
        let choice = (try? choose(thumb)) ?? ImageChoice(photo: false, text: 0, flat: 1, colors: 0)
        let png = try encode(image, type: UTType.png.identifier as CFString, orientation: orientation)
        var bytes = png, ext = "png", reason = "PNG schützt Text, Kanten und unklare Bildinhalte."
        let settingsURL = support.appendingPathComponent("settings.json")
        let settings = (try? JSONSerialization.jsonObject(with: Data(contentsOf: settingsURL))) as? [String: Any]
        if choice.photo && settings?["allowJPEG"] as? Bool != false {
            let jpeg = try encode(image, type: UTType.jpeg.identifier as CFString, orientation: orientation)
            if jpeg.count < png.count * 4 / 5 { bytes = jpeg; ext = "jpg"; reason = "Fotografischer Inhalt ohne erkannten Text; JPG spart mindestens 20 % gegenüber PNG." }
        }
        let target = url.deletingLastPathComponent()
            .appendingPathComponent(url.deletingPathExtension().lastPathComponent + " – Teilen." + ext)
        guard !fm.fileExists(atPath: target.path) else { throw failure("Die Teilen-Kopie existiert bereits und wird nicht überschrieben.") }
        guard try stamp(url) == before, sha(try Data(contentsOf: url)) == inputHash else { throw failure("Die Quelle wurde während der Verarbeitung verändert.") }
        let temp = root.appendingPathComponent(".snapshift-" + UUID().uuidString + ".tmp")
        defer { try? fm.removeItem(at: temp) }
        try bytes.write(to: temp, options: .withoutOverwriting)
        guard let check = CGImageSourceCreateWithURL(temp as CFURL, nil), let checkImage = CGImageSourceCreateImageAtIndex(check, 0, nil), checkImage.width == image.width, checkImage.height == image.height else { throw failure("Die Ausgabekontrolle ist fehlgeschlagen.") }
        guard link(temp.path, target.path) == 0 else { throw failure("Die Ausgabe konnte nicht ohne Überschreiben veröffentlicht werden.") }
        let report = ConversionReport(input: url.lastPathComponent, output: target.lastPathComponent, format: ext, reason: reason, textRegions: choice.text, flatFraction: choice.flat, colorBins: choice.colors, inputSHA256: inputHash, outputSHA256: sha(bytes), toneMapping: "Apple ImageIO DecodeToSDR → sRGB, 8 Bit")
        try JSONEncoder().encode(report).write(to: receiptURL, options: .atomic)
        return report
    }
}
