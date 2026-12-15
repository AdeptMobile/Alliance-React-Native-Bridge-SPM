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
            checksum: "587389619daa8b59244cdc351ad4104156f24b3ca42786f0a00f756fdbe7037a"
        ),
        .binaryTarget(
            name: "hermesvm",
            url: "https://github.com/AdeptMobile/Alliance-React-Native-Bridge-SPM/releases/download/2.1.0/hermesvm.xcframework.zip",
            checksum: "0bc1b6e94c895931276f56d35099c52680eab607753fd454d9ad9c6923468570"
        ),
        .binaryTarget(
            name: "React",
            url: "https://github.com/AdeptMobile/Alliance-React-Native-Bridge-SPM/releases/download/2.1.0/React.xcframework.zip",
            checksum: "799625128f2111bf8c5cac06395d5c933629f210afc2371f17bb6036434961f4"
        ),
        .binaryTarget(
            name: "ReactNativeDependencies",
            url: "https://github.com/AdeptMobile/Alliance-React-Native-Bridge-SPM/releases/download/2.1.0/ReactNativeDependencies.xcframework.zip",
            checksum: "f433f565f5ac7cc6d413edfdfa59c0155ed12bc4d689c985d7089aea5072fc63"
        ),
    ]
)
