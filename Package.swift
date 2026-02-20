// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "FileIconKit",
    platforms: [.macOS(.v14)],
    products: [
        .library(
            name: "FileIconKit",
            targets: ["FileIconKit"]
        ),
    ],
    targets: [
        .target(name: "FileIconKit"),
        .testTarget(
            name: "FileIconKitTests",
            dependencies: ["FileIconKit"]
        ),
    ]
)
