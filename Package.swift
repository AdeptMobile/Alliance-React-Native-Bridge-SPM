// swift-tools-version:5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "AllianceReactNativeBridge",
    platforms: [
        .iOS(.v15),
    ],
    products: [
        // The bridge links React, ReactNativeDependencies and hermesvm dynamically, so an app
        // needs all four frameworks embedded. BlazeSDK comes from the app's own package list.
        .library(
            name: "AllianceReactNativeBridge",
            targets: ["AllianceReactNativeBridgeWrapper", "hermesvm", "React", "ReactNativeDependencies"]),
    ],
    targets: [
        .target(
            name: "AllianceReactNativeBridgeWrapper",
            dependencies: [
                .target(name: "AllianceReactNativeBridge"),
            ],
            path: "AllianceReactNativeBridgeWrapper"
        ),
        .binaryTarget(
            name: "AllianceReactNativeBridge",
            url: "https://github.com/AdeptMobile/Alliance-React-Native-Bridge-SPM/releases/download/2.1.0/AllianceReactNativeBridge.xcframework.zip",
            checksum: "e5e749cbb2d5f1c24cfc1ac2cf7748a0e92ebc9d60d6f5fa200b28571ff536f2"
        ),
        .binaryTarget(
            name: "hermesvm",
            url: "https://github.com/AdeptMobile/Alliance-React-Native-Bridge-SPM/releases/download/2.1.0/hermesvm.xcframework.zip",
            checksum: "82eba7684777260693472c72a14eb14128a88b4a29215c2b8fec5684eaba8784"
        ),
        .binaryTarget(
            name: "React",
            url: "https://github.com/AdeptMobile/Alliance-React-Native-Bridge-SPM/releases/download/2.1.0/React.xcframework.zip",
            checksum: "178018173b9ee848ec70cd81c9385ff62fa4813fd5edda87c9eeea9af6815d4b"
        ),
        .binaryTarget(
            name: "ReactNativeDependencies",
            url: "https://github.com/AdeptMobile/Alliance-React-Native-Bridge-SPM/releases/download/2.1.0/ReactNativeDependencies.xcframework.zip",
            checksum: "751b4e3ef134417ff02e88261f337387a80d0bcb458cb5296cb133c8c0b48892"
        ),
    ]
)
