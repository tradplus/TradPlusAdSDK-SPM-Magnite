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
            .exact("15.20.0")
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
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-Magnite/releases/download/15.20.0/TPMagniteAdapter-15.20.0.xcframework.zip",
            checksum: "2bcb6b5b7d78ca98794b7bd29811ff30d60a85baf58e16589ed5cffc7dfb4f46"
        ),
    ]
)
