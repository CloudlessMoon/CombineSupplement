// swift-tools-version:6.4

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
            targets: ["CombineSupplement"]
        ),
        .library(
            name: "CombineSupplementCore",
            targets: ["CombineSupplementCore"]
        ),
        .library(
            name: "CombineSupplementReplay",
            targets: ["CombineSupplementCore", "CombineSupplementReplay"]
        ),
        .library(
            name: "CombineSupplementPropertyWrapper",
            targets: [
                "CombineSupplementCore",
                "CombineSupplementReplay",
                "CombineSupplementPropertyWrapper"
            ]
        ),
        .library(
            name: "CombineSupplementCancellable",
            targets: ["CombineSupplementCore", "CombineSupplementCancellable"]
        ),
        .library(
            name: "CombineSupplementScheduler",
            targets: ["CombineSupplementCore", "CombineSupplementScheduler"]
        ),
        .library(
            name: "CombineSupplementExtension",
            targets: ["CombineSupplementCore", "CombineSupplementExtension"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/CloudlessMoon/ThreadSafe", .upToNextMajor(from: "3.0.0"))
    ],
    targets: [
        .target(
            name: "CombineSupplement",
            dependencies: [
                .target(name: "CombineSupplementCore"),
                .target(name: "CombineSupplementReplay"),
                .target(name: "CombineSupplementPropertyWrapper"),
                .target(name: "CombineSupplementCancellable"),
                .target(name: "CombineSupplementScheduler"),
                .target(name: "CombineSupplementExtension")
            ],
            path: "Sources/CombineSupplement"
        ),
        .target(
            name: "CombineSupplementCore",
            dependencies: [
                .product(name: "ThreadSafe", package: "ThreadSafe")
            ],
            path: "Sources/Core"
        ),
        .target(
            name: "CombineSupplementReplay",
            dependencies: [
                .target(name: "CombineSupplementCore")
            ],
            path: "Sources/Replay"
        ),
        .target(
            name: "CombineSupplementPropertyWrapper",
            dependencies: [
                .target(name: "CombineSupplementReplay")
            ],
            path: "Sources/PropertyWrapper"
        ),
        .target(
            name: "CombineSupplementCancellable",
            dependencies: [
                .target(name: "CombineSupplementCore"),
                .product(name: "ThreadSafe", package: "ThreadSafe")
            ],
            path: "Sources/Cancellable"
        ),
        .target(
            name: "CombineSupplementScheduler",
            dependencies: [
                .target(name: "CombineSupplementCore"),
                .product(name: "ThreadSafe", package: "ThreadSafe")
            ],
            path: "Sources/Scheduler"
        ),
        .target(
            name: "CombineSupplementExtension",
            dependencies: [
                .target(name: "CombineSupplementCore")
            ],
            path: "Sources/Extension"
        ),
    ],
    swiftLanguageModes: [.v5]
)
