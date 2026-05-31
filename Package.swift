// swift-tools-version:5.7
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "TukTukApp",
    defaultLocalization: "ru",
    platforms: [.iOS("16.0")],
    products: [
        .library(
            name: "TukTukMain",
            targets: ["TukTukMain"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/SwiftGen/SwiftGenPlugin",
            exact: "6.6.0"
        ),
        .package(
            url: "https://github.com/uber/needle.git",
            exact: "0.23.0"
        ),
    ],
    targets: [
        // MARK: - TukTukMain

        .target(
            name: "TukTukMain",
            dependencies: [
                "TukTukPersistence",
                .product(name: "NeedleFoundation", package: "needle"),
            ],
            path: "Modules/TukTukMain",
            plugins: [
                .plugin(
                    name: "SwiftGenPlugin",
                    package: "SwiftGenPlugin"
                ),
                .plugin(
                    name: "NeedleFoundation",
                    package: "needle"
                ),
            ]
        ),

        .target(
            name: "TukTukUtils",
            dependencies: [
                // .product(name: "NeedleFoundation", package: "needle"),
            ],
            path: "Modules/TukTukUtils"
        ),

        .target(
            name: "TukTukPersistence",
            dependencies: [
                "TukTukUtils",
                // .product(name: "NeedleFoundation", package: "needle"),
            ],
            path: "Modules/TukTukPersistence"
        ),
    ]
)
