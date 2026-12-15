import CoreGraphics
import Foundation
import ImageIO
// trim <in.png> <out.png>: crops to the opaque window, dropping the transparent shadow around it.
let a = CommandLine.arguments
let src = CGImageSourceCreateWithURL(URL(fileURLWithPath: a[1]) as CFURL, nil)!
let img = CGImageSourceCreateImageAtIndex(src, 0, nil)!
let w = img.width, h = img.height
var px = [UInt8](repeating: 0, count: w * h * 4)
let ctx = CGContext(data: &px, width: w, height: h, bitsPerComponent: 8, bytesPerRow: w * 4, space: CGColorSpaceCreateDeviceRGB(),
                    bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
ctx.draw(img, in: CGRect(x: 0, y: 0, width: w, height: h))
var minX = w, minY = h, maxX = -1, maxY = -1
for y in 0..<h { for x in 0..<w where px[(y * w + x) * 4 + 3] > 245 { minX = min(minX, x); maxX = max(maxX, x); minY = min(minY, y); maxY = max(maxY, y) } }
let rect = CGRect(x: minX, y: minY, width: maxX - minX + 1, height: maxY - minY + 1)
let out = img.cropping(to: rect)!
let dest = CGImageDestinationCreateWithURL(URL(fileURLWithPath: a[2]) as CFURL, "public.png" as CFString, 1, nil)!
CGImageDestinationAddImage(dest, out, CGImageSourceCopyPropertiesAtIndex(src, 0, nil))
CGImageDestinationFinalize(dest)
print("\(w)x\(h) -> \(out.width)x\(out.height)")
