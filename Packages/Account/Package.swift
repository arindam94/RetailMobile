// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "Account",
    platforms: [
        .iOS(.v17)
    ],
    products: [
        .library(
            name: "Account",
            targets: ["Account"]
        )
    ],
    targets: [
        .target(
            name: "Account"
        ),
        .testTarget(
            name: "AccountTests",
            dependencies: ["Account"]
        )
    ]
)
