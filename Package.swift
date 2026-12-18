
// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "SifliOtaSDK",
    platforms: [
        .iOS(.v13),
        .macOS(.v10_15)
    ],
    products: [
        .library(
            name: "SifliOtaSDK",
            targets: ["SifliOtaSDK"]),
    ],
    dependencies: [
        .package(
            url: "https://github.com/OpenSiFli/SifliOCore.git",
            .upToNextMajor(from: "2.2.8")
        ),
        .package(
            url: "https://github.com/OpenSiFli/SifliSol2Model_iOS.git",
            .upToNextMajor(from: "3.3.11")
        )
    ],

    targets: [
        .binaryTarget(
            name: "SifliOtaSDK",
            path: "Sources/SifliOtaSDK/SifliOtaSDK.xcframework"
        ),
        .testTarget(
            name: "SifliOtaSDKTests",
            dependencies: ["SifliOtaSDK"]
        ),
    ]
)


