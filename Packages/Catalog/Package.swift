// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "Catalog",
    platforms: [
        .iOS(.v17)
    ],
    products: [
        .library(
            name: "Catalog",
            targets: ["Catalog"]
        )
    ],
    targets: [
        .target(
            name: "Catalog"
        ),
        .testTarget(
            name: "CatalogTests",
            dependencies: ["Catalog"]
        )
    ]
)
