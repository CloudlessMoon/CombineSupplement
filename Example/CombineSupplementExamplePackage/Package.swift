// swift-tools-version:5.9
import PackageDescription

// 示例工程的壳包：把 Example 直接 import 的依赖收拢成一个静态产品，target 只链接它（做法同 rm-shared-kit/Example）。
let package = Package(
    name: "CombineSupplementExamplePackage",
    platforms: [
        .iOS(.v17),
        .macCatalyst(.v17)
    ],
    products: [
        .library(name: "CombineSupplementExampleDeps", type: .static, targets: ["Default"])
    ],
    dependencies: [
        .package(path: "../..")
    ],
    targets: [
        .target(name: "Default", dependencies: [
            .product(name: "CombineSupplement", package: "CombineSupplement")
        ])
    ]
)
