// swift-tools-version:6.4
import PackageDescription

// 示例工程的壳包：把 Example 直接 import 的依赖收拢成一个静态产品，target 只链接它（做法同 rm-shared-kit/Example）。
let package = Package(
    name: "CombineSupplementExamplePackage",
    platforms: [
        .iOS(.v17),
        .macCatalyst(.v17)
    ],
    products: [
        .library(name: "CombineSupplementExampleDeps", type: .static, targets: ["Default", "Debug"])
    ],
    dependencies: [
        .package(path: "../.."),
        .package(url: "https://github.com/SimplyDanny/SwiftLintPlugins", .upToNextMinor(from: "0.65.1"))
    ],
    targets: [
        .target(name: "Default", dependencies: [
            .product(name: "CombineSupplement", package: "CombineSupplement"),
            .product(name: "CombineSupplementPropertyWrapper", package: "CombineSupplement"),
            .product(name: "CombineSupplementCancellable", package: "CombineSupplement"),
            .product(name: "CombineSupplementScheduler", package: "CombineSupplement")
        ]),
        .target(
            name: "Debug",
            dependencies: [],
            plugins: [
                .plugin(name: "SwiftLintBuildToolPlugin", package: "SwiftLintPlugins")
            ]
        )
    ]
)
