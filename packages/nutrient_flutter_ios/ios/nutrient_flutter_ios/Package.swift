// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

// Swift Package Manager manifest for the iOS side of nutrient_flutter_ios. Flutter uses
// it when Swift Package Manager is enabled and falls back to ../nutrient_flutter_ios.podspec
// otherwise; keep the two in sync.
//
// The Objective-C FFI sources in ../ffi are not part of this package. The native-assets
// hook (hook/build.dart) compiles them into nutrient_flutter_ios_ffi.dylib.
let package = Package(
    name: "nutrient_flutter_ios",
    platforms: [
        .iOS("17.0")
    ],
    products: [
        .library(name: "nutrient-flutter-ios", targets: ["nutrient_flutter_ios"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        // Must match the PSPDFKit and Instant pins in ../nutrient_flutter_ios.podspec.
        .package(url: "https://github.com/PSPDFKit/PSPDFKit-SP", exact: "27.1.0"),
        .package(url: "https://github.com/PSPDFKit/Instant-SP", exact: "27.1.0"),
    ],
    targets: [
        .target(
            name: "nutrient_flutter_ios",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "PSPDFKit", package: "PSPDFKit-SP"),
                .product(name: "Instant", package: "Instant-SP"),
            ],
            linkerSettings: [
                .linkedFramework("PencilKit", .when(platforms: [.iOS]))
            ]
        )
    ]
)
