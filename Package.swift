// swift-tools-version:5.6
import PackageDescription

let package = Package(
    name: "UnityVideoCreator",
    platforms: [
        .iOS(.v14),
        .macOS(.v12)
    ],
    products: [
        .library(
            name: "UnityVideoCreator",
            type: .dynamic,
            targets: ["UnityVideoCreator"]
        )
    ],
    targets: [
        .target(
            name: "UnityVideoCreator",
            dependencies: [],
            path: "Sources/UnityVideoCreator"
        ),
        .testTarget(
            name: "UnityVideoCreatorTests",
            dependencies: ["UnityVideoCreator"],
            path: "Tests/UnityVideoCreatorTests"
        )
    ]
)