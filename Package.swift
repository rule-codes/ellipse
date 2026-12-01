// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "ellipse",
    platforms: [.macOS(.v27), .iOS(.v27), .tvOS(.v27), .watchOS(.v27), .visionOS(.v27)],
    products: [.library(name: "Ellipse", targets: ["Ellipse"])],
    dependencies: [
        .package(url: "https://github.com/rule-codes/magnitude", branch: "main"),
        .package(url: "https://github.com/rule-codes/rotation", branch: "main"),
    ],
    targets: [
        .target(
            name: "Ellipse",
            dependencies: [
                .product(name: "Magnitude", package: "magnitude"),
                .product(name: "Rotation", package: "rotation"),
            ]
        ),
        .testTarget(name: "Ellipse Tests", dependencies: [.target(name: "Ellipse")]),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
