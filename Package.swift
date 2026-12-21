// swift-tools-version:5.3

import PackageDescription

let package = Package(
    name: "Rudder-Bugsnag",
    platforms: [
        .iOS("15.0")
    ],
    products: [
        .library(
            name: "Rudder-Bugsnag",
            targets: ["Rudder-Bugsnag"]),
    ],
    dependencies: [
        .package(name: "Bugsnag", url: "https://github.com/bugsnag/bugsnag-cocoa", .upToNextMajor(from: "6.26.0")),
        .package(name: "Rudder", url: "https://github.com/rudderlabs/rudder-sdk-ios", .upToNextMajor(from: "1.12.0")),
    ],

    targets: [
        .target(
            name: "Rudder-Bugsnag",
            dependencies: [
                .product(name: "Bugsnag", package: "Bugsnag"),
                .product(name: "Rudder", package: "Rudder"),
            ],
            path: "Rudder-Bugsnag",
            sources: ["Classes/"],
            publicHeadersPath: "Classes/",
            cSettings: [
                .headerSearchPath("Classes/")
            ]
        ),
    ]
)
