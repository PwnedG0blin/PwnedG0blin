import AppKit
let out = URL(fileURLWithPath: CommandLine.arguments[1])
try FileManager.default.createDirectory(at: out, withIntermediateDirectories: true)
func png(_ size: NSSize, _ draw: () -> Void) -> Data {
    let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: Int(size.width), pixelsHigh: Int(size.height), bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
    NSGraphicsContext.saveGraphicsState(); NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
    draw(); NSGraphicsContext.restoreGraphicsState()
    return rep.representation(using: .png, properties: [:])!
}
let icon = png(NSSize(width: 1024, height: 1024)) {
    let shape = NSBezierPath(roundedRect: NSRect(x: 12, y: 12, width: 1000, height: 1000), xRadius: 220, yRadius: 220)
    NSGradient(starting: NSColor(calibratedRed: 0.12, green: 0.42, blue: 0.98, alpha: 1), ending: NSColor(calibratedRed: 0.46, green: 0.22, blue: 0.87, alpha: 1))!.draw(in: shape, angle: -55)
    NSColor.white.withAlphaComponent(0.15).setFill()
    NSBezierPath(roundedRect: NSRect(x: 155, y: 275, width: 610, height: 530), xRadius: 80, yRadius: 80).fill()
    NSColor.white.setStroke()
    let frame = NSBezierPath(roundedRect: NSRect(x: 220, y: 220, width: 610, height: 530), xRadius: 75, yRadius: 75); frame.lineWidth = 30; frame.stroke()
    let hill = NSBezierPath(); hill.move(to: NSPoint(x: 245, y: 330)); hill.line(to: NSPoint(x: 415, y: 510)); hill.line(to: NSPoint(x: 560, y: 360)); hill.line(to: NSPoint(x: 650, y: 440)); hill.line(to: NSPoint(x: 805, y: 285)); hill.lineWidth = 25; hill.lineJoinStyle = .round; hill.stroke()
    NSColor.white.setFill(); NSBezierPath(ovalIn: NSRect(x: 640, y: 565, width: 85, height: 85)).fill()
    let arrow = NSBezierPath(); arrow.lineWidth = 28; arrow.lineCapStyle = .round; arrow.lineJoinStyle = .round
    arrow.move(to: NSPoint(x: 360, y: 135)); arrow.line(to: NSPoint(x: 680, y: 135)); arrow.line(to: NSPoint(x: 625, y: 190)); arrow.move(to: NSPoint(x: 680, y: 135)); arrow.line(to: NSPoint(x: 625, y: 80)); arrow.stroke()
    let sparkle = NSBezierPath(); sparkle.move(to: NSPoint(x: 195,y: 870)); sparkle.line(to:NSPoint(x:210,y:915)); sparkle.line(to:NSPoint(x:225,y:870)); sparkle.line(to:NSPoint(x:270,y:855)); sparkle.line(to:NSPoint(x:225,y:840)); sparkle.line(to:NSPoint(x:210,y:795)); sparkle.line(to:NSPoint(x:195,y:840)); sparkle.line(to:NSPoint(x:150,y:855)); sparkle.close();sparkle.fill()
}
try icon.write(to: out.appendingPathComponent("icon-1024.png"))
let background = png(NSSize(width: 540, height: 320)) {
    NSColor.white.setFill(); NSRect(x: 0,y: 0,width: 540,height: 320).fill()
    ("SnapShift" as NSString).draw(at: NSPoint(x: 33,y: 264), withAttributes:[.font:NSFont.systemFont(ofSize:25,weight:.semibold),.foregroundColor:NSColor(calibratedWhite:0.15,alpha:1)])
    ("App in den Programme-Ordner ziehen" as NSString).draw(at:NSPoint(x:33,y:239),withAttributes:[.font:NSFont.systemFont(ofSize:13),.foregroundColor:NSColor.secondaryLabelColor])
    NSColor.systemIndigo.setStroke();let arrow=NSBezierPath();arrow.lineWidth=3;arrow.lineCapStyle = .round;arrow.move(to:NSPoint(x:232,y:110));arrow.line(to:NSPoint(x:306,y:110));arrow.line(to:NSPoint(x:293,y:123));arrow.move(to:NSPoint(x:306,y:110));arrow.line(to:NSPoint(x:293,y:97));arrow.stroke()
    ("Local · Free · No periodic polling" as NSString).draw(at:NSPoint(x:33,y:25),withAttributes:[.font:NSFont.systemFont(ofSize:11),.foregroundColor:NSColor(calibratedWhite:0.4,alpha:1)])
}
try background.write(to: out.appendingPathComponent("background.png"))
