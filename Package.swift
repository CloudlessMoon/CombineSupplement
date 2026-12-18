// swift-tools-version:5.9

import PackageDescription

let package = Package(
    name: "CombineSupplement",
    platforms: [
        .iOS(.v17),
        .macCatalyst(.v17)
    ],
    products: [
        .library(
            name: "CombineSupplement",
            targets: ["CombineSupplement"])
    ],
    dependencies: [
        .package(url: "https://github.com/CloudlessMoon/ThreadSafe", .upToNextMinor(from: "2.0.0"))
    ],
    targets: [
        .target(
            name: "CombineSupplement",
            dependencies: ["ThreadSafe"],
            path: "Sources")
    ],
    swiftLanguageVersions: [.v5]
)
