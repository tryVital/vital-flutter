// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "vital_devices_ios",
    platforms: [
        .iOS("14.0")
    ],
    products: [
        .library(name: "vital-devices-ios", targets: ["vital_devices_ios"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        .package(url: "https://github.com/tryVital/vital-ios.git", .upToNextMinor(from: "1.10.0")),
        .package(url: "https://github.com/StarryInternet/CombineCoreBluetooth.git", from: "0.3.0"),
    ],
    targets: [
        .target(
            name: "vital_devices_ios",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "VitalCore", package: "vital-ios"),
                .product(name: "VitalDevices", package: "vital-ios"),
                .product(name: "CombineCoreBluetooth", package: "CombineCoreBluetooth"),
            ]
        )
    ]
)
