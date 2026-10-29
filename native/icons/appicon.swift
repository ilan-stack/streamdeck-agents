import AppKit
// usage: appicon <App name | bundle id | /path/App.app> <out.png>  - the app's real icon, 512 px
let a = CommandLine.arguments
guard a.count >= 3 else { exit(64) }
let ws = NSWorkspace.shared
var path: String? = nil
if a[1].hasSuffix(".app"), FileManager.default.fileExists(atPath: a[1]) { path = a[1] }
if path == nil, let u = ws.urlForApplication(withBundleIdentifier: a[1]) { path = u.path }
if path == nil, let p = ws.fullPath(forApplication: a[1]) { path = p }
guard let appPath = path else { FileHandle.standardError.write("app not found\n".data(using: .utf8)!); exit(2) }
let img = ws.icon(forFile: appPath); img.size = NSSize(width: 512, height: 512)
let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: 512, pixelsHigh: 512, bitsPerSample: 8,
  samplesPerPixel: 4, hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
NSGraphicsContext.saveGraphicsState(); NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
img.draw(in: NSRect(x: 0, y: 0, width: 512, height: 512)); NSGraphicsContext.restoreGraphicsState()
try! rep.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: a[2]))
print(appPath)
