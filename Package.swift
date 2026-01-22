// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "QuickNotes",
    platforms: [
        .macOS(.v13)
    ],
    products: [
        .executable(
            name: "QuickNotes",
            targets: ["QuickNotes"]
        )
    ],
    targets: [
        .executableTarget(
            name: "QuickNotes",
            path: "Sources/QuickNotes"
        )
    ]
)
