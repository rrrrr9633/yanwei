import Foundation
import PDFKit
import AppKit

guard CommandLine.arguments.count > 2 else { exit(2) }
let src = URL(fileURLWithPath: CommandLine.arguments[1])
let dir = URL(fileURLWithPath: CommandLine.arguments[2], isDirectory: true)
guard let doc = PDFDocument(url: src) else { exit(3) }

let n = min(doc.pageCount, 12)
for i in 0..<n {
    guard let page = doc.page(at: i) else { continue }
    let box = page.bounds(for: .mediaBox)
    let scale: CGFloat = 2.0
    let w = max(1, Int(box.width * scale))
    let h = max(1, Int(box.height * scale))
    let img = NSImage(size: NSSize(width: w, height: h))
    img.lockFocus()
    if let ctx = NSGraphicsContext.current?.cgContext {
        ctx.setFillColor(NSColor.white.cgColor)
        ctx.fill(CGRect(x: 0, y: 0, width: w, height: h))
        ctx.saveGState()
        ctx.scaleBy(x: scale, y: scale)
        page.draw(with: .mediaBox, to: ctx)
        ctx.restoreGState()
    }
    img.unlockFocus()
    guard let tiff = img.tiffRepresentation,
          let rep = NSBitmapImageRep(data: tiff),
          let jpg = rep.representation(using: .jpeg, properties: [.compressionFactor: 0.86]) else { continue }
    let out = dir.appendingPathComponent(String(format: "p%02d.jpg", i + 1))
    try jpg.write(to: out)
}
