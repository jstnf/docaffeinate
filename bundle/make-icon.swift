#!/usr/bin/env swift
import AppKit
import Foundation

guard CommandLine.arguments.count == 2 else {
    FileHandle.standardError.write(Data("usage: make-icon.swift <output.iconset>\n".utf8))
    exit(2)
}

let outputDir = URL(fileURLWithPath: CommandLine.arguments[1])
try? FileManager.default.createDirectory(at: outputDir, withIntermediateDirectories: true)

// (filename, pixel size)
let entries: [(String, Int)] = [
    ("icon_16x16.png",      16),
    ("icon_16x16@2x.png",   32),
    ("icon_32x32.png",      32),
    ("icon_32x32@2x.png",   64),
    ("icon_128x128.png",   128),
    ("icon_128x128@2x.png",256),
    ("icon_256x256.png",   256),
    ("icon_256x256@2x.png",512),
    ("icon_512x512.png",   512),
    ("icon_512x512@2x.png",1024),
]

let symbolName = "cup.and.saucer.fill"
guard let symbol = NSImage(systemSymbolName: symbolName, accessibilityDescription: nil) else {
    FileHandle.standardError.write(Data("symbol not found: \(symbolName)\n".utf8))
    exit(1)
}

// Large weight for crisp rendering at icon sizes.
let config = NSImage.SymbolConfiguration(pointSize: 800, weight: .regular, scale: .large)
    .applying(.init(paletteColors: [NSColor(calibratedRed: 0.45, green: 0.28, blue: 0.14, alpha: 1.0)]))
guard let configured = symbol.withSymbolConfiguration(config) else {
    FileHandle.standardError.write(Data("failed to apply symbol config\n".utf8))
    exit(1)
}

func render(size: Int, to url: URL) throws {
    let canvas = NSImage(size: NSSize(width: size, height: size))
    canvas.lockFocus()
    NSColor.clear.set()
    NSRect(x: 0, y: 0, width: size, height: size).fill()

    // Scale the symbol to ~80% of canvas, centered.
    let target = CGFloat(size) * 0.8
    let symSize = configured.size
    let scale = min(target / symSize.width, target / symSize.height)
    let drawSize = NSSize(width: symSize.width * scale, height: symSize.height * scale)
    let origin = NSPoint(
        x: (CGFloat(size) - drawSize.width) / 2,
        y: (CGFloat(size) - drawSize.height) / 2
    )
    configured.draw(in: NSRect(origin: origin, size: drawSize))
    canvas.unlockFocus()

    guard let tiff = canvas.tiffRepresentation,
          let rep = NSBitmapImageRep(data: tiff),
          let png = rep.representation(using: .png, properties: [:])
    else {
        throw NSError(domain: "make-icon", code: 1)
    }
    try png.write(to: url)
}

for (name, size) in entries {
    let url = outputDir.appendingPathComponent(name)
    try render(size: size, to: url)
    print("wrote \(url.path)")
}
