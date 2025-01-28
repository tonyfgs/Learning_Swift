// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "Modele",
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "Modele",
            targets: ["Modele"]),
    ],
    dependencies: [
            .package(path: "../Extension")
        ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "Modele"),
        .testTarget(
            name: "ModeleTests",
            dependencies: ["Modele", "Extension"]
        ),
    ]
)
