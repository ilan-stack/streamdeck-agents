import AppKit
// usage: sfsymbol <name> <out.png> ; renders a white SF Symbol at ~300pt
let a = CommandLine.arguments
guard let base = NSImage(systemSymbolName: a[1], accessibilityDescription: nil) else { print("MISSING \(a[1])"); exit(1) }
let cfg = NSImage.SymbolConfiguration(pointSize: 300, weight: .semibold).applying(.init(paletteColors: [.white]))
let img = base.withSymbolConfiguration(cfg)!
let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: Int(img.size.width), pixelsHigh: Int(img.size.height),
  bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
NSGraphicsContext.saveGraphicsState(); NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
img.draw(in: NSRect(origin: .zero, size: img.size)); NSGraphicsContext.restoreGraphicsState()
try! rep.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: a[2]))
