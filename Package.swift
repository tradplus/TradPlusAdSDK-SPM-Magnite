// swift-tools-version:5.7

import PackageDescription

let package = Package(
    name: "TradPlusMagniteAdapter",
    platforms: [
        .iOS(.v12),
    ],
    products: [
        .library(
            name: "TradPlusMagniteAdapter",
            targets: ["TradPlusMagniteAdapter"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM.git",
            .upToNextMinor(from: "15.21.0")
        ),
        .package(
            url: "https://github.com/MagniteEngineering/swift-package-manager.git",
            .exact("1.0.6")
        ),
    ],
    targets: [
        .target(
            name: "TradPlusMagniteAdapter",
            dependencies: [
                .target(name: "TPMagniteAdapter"),
                .product(name: "TradPlusAdSDK", package: "TradPlusAdSDK-SPM"),
                .product(name: "MagniteSDK", package: "swift-package-manager"),
            ],
            path: ".",
            sources: ["Sources/TradPlusMagniteAdapter/TradPlusMagniteAdapter.swift"]
        ),
        .binaryTarget(
            name: "TPMagniteAdapter",
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-Magnite/releases/download/15.21.0/TPMagniteAdapter-15.21.0.xcframework.zip",
            checksum: "b6751cda60a5769d3548d69545afebb36ce9c865160e05f0fd8d2311658853ef"
        ),
    ]
)
