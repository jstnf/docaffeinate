// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "docaffeinate",
    platforms: [.macOS(.v13)],
    targets: [
        .executableTarget(
            name: "docaffeinate",
            path: "Sources/docaffeinate"
        )
    ]
)
