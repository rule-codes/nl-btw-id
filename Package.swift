// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "nl-btw-id",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "NL BTW ID", targets: ["NL BTW ID"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/nl-publications", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-7064", branch: "main"),
    ],
    targets: [
        .target(
            name: "NL BTW ID",
            dependencies: [
                .product(name: "NL", package: "nl-publications"),
                .product(name: "ISO 7064", package: "iso-7064"),
            ]
        ),
        .testTarget(
            name: "NL BTW ID Tests",
            dependencies: [.target(name: "NL BTW ID")]
        ),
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
