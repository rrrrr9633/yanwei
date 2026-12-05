import Foundation
import Vision
import AppKit

guard CommandLine.arguments.count > 1 else { exit(2) }
let url = URL(fileURLWithPath: CommandLine.arguments[1])
guard let img = NSImage(contentsOf: url),
      let tiff = img.tiffRepresentation,
      let bmp = NSBitmapImageRep(data: tiff),
      let cg = bmp.cgImage else { exit(3) }

let request = VNRecognizeTextRequest()
request.recognitionLevel = .accurate
request.usesLanguageCorrection = false
request.recognitionLanguages = ["en-US", "zh-Hans"]

let handler = VNImageRequestHandler(cgImage: cg, options: [:])
do { try handler.perform([request]) } catch { exit(4) }

for obs in request.results ?? [] {
    guard let cand = obs.topCandidates(1).first else { continue }
    let r = obs.boundingBox
    let text = cand.string.replacingOccurrences(of: " ", with: "")
    print("\(text)\t\(r.origin.x)\t\(r.origin.y)\t\(r.size.width)\t\(r.size.height)\t\(cand.confidence)")
}
