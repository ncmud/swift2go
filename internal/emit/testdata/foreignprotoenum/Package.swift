// swift-tools-version:6.1
import PackageDescription

let package = Package(
    name: "ForeignProtoEnum",
    platforms: [.macOS(.v13)],
    targets: [
        .target(name: "Lib"),
        .target(name: "App", dependencies: ["Lib"]),
    ]
)
