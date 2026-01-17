// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "SpatialInteractionStateMachine",
    platforms: [
        .iOS(.v17),
        .macOS(.v14),
        .visionOS(.v1)
    ],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "SpatialInteraction",
            targets: ["SpatialInteraction"]),
        .executable(
            name: "CLI_Demo",
            targets: ["CLI_Demo"])
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "SpatialInteraction"),
        .executableTarget(
            name: "CLI_Demo",
            dependencies: ["SpatialInteraction"]),
        .testTarget(
            name: "SpatialInteractionTests",
            dependencies: ["SpatialInteraction"]),
    ]
)
