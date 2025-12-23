// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "Zippopotamus",
    platforms: [
        .iOS(.v18),
        .macCatalyst(.v18),
        .macOS(.v15),
        .tvOS(.v18),
        .watchOS(.v11),
        .visionOS(.v2),
    ],
    products: [
        .library(
            name: "Zippopotamus",
            targets: ["Zippopotamus"]
        )
    ],
    targets: [
        .target(
            name: "Zippopotamus"
        ),
        .testTarget(
            name: "ZippopotamusTests",
            dependencies: ["Zippopotamus"]
        ),
    ]
)
