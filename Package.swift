// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "AgentSpinners",
    platforms: [
        .iOS(.v16),
        .macOS(.v13),
        .tvOS(.v16),
        .watchOS(.v9),
        .visionOS(.v1),
    ],
    products: [
        .library(
            name: "AgentSpinners",
            targets: ["AgentSpinners"]
        ),
    ],
    targets: [
        .target(
            name: "AgentSpinners",
            path: "Sources/AgentSpinners"
        ),
        .testTarget(
            name: "AgentSpinnersTests",
            dependencies: ["AgentSpinners"],
            path: "Tests/AgentSpinnersTests"
        ),
    ]
)
