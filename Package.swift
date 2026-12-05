// swift-tools-version: 6.0
// sPrint 0.1.9 — written by sPrint's release workflow.
import PackageDescription

let package = Package(
    name: "SPrint",
    platforms: [.macOS(.v13), .iOS(.v15)],
    products: [
        .library(name: "SPrint", targets: ["SPrint"]),
    ],
    targets: [
        .binaryTarget(
            name: "CSPrint",
            url: "https://github.com/Goodneo-Solutions/sprint-releases/releases/download/0.1.9/CSPrint.xcframework.zip",
            checksum: "717e349fe6ca00af3ce7bf9d856dd5b64af9f4428c715abfd8b5bded5d013621"
        ),
        .target(name: "SPrint", dependencies: ["CSPrint"], path: "Sources/SPrint"),
    ],
    swiftLanguageModes: [.v6]
)
