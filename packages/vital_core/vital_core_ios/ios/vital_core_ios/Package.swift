// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "vital_core_ios",
    platforms: [
        .iOS("14.0")
    ],
    products: [
        .library(name: "vital-core-ios", targets: ["vital_core_ios"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        .package(url: "https://github.com/tryVital/vital-ios.git", .upToNextMinor(from: "1.10.0")),
    ],
    targets: [
        .target(
            name: "vital_core_ios",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "VitalCore", package: "vital-ios"),
            ]
        )
    ]
)
