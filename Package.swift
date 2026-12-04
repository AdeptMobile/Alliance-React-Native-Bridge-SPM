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
            url: "https://github.com/AdeptMobile/Alliance-React-Native-Bridge-SPM/releases/download/2.0.0/AllianceReactNativeBridge.xcframework.zip",
            checksum: "f7d74554111b60707cf6cca89cc90a901ac9f40eb822456c37bb59811bbf1829"
        ),
        .binaryTarget(
            name: "hermesvm",
            url: "https://github.com/AdeptMobile/Alliance-React-Native-Bridge-SPM/releases/download/2.0.0/hermesvm.xcframework.zip",
            checksum: "0911d5e2b70b8b0f660201769f32d429547427871f92127e0790298d003cb9b1"
        ),
        .binaryTarget(
            name: "React",
            url: "https://github.com/AdeptMobile/Alliance-React-Native-Bridge-SPM/releases/download/2.0.0/React.xcframework.zip",
            checksum: "31ff1af80f7a7dd00dbda0947df5009a87edb37cd04699c98e53f05e771cbb54"
        ),
        .binaryTarget(
            name: "ReactNativeDependencies",
            url: "https://github.com/AdeptMobile/Alliance-React-Native-Bridge-SPM/releases/download/2.0.0/ReactNativeDependencies.xcframework.zip",
            checksum: "10043634375bb050c529bc9b79c8e86482f8bdb549b63e846cca47a1cb19a7f4"
        ),
    ]
)
