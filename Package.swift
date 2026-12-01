// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorIsRoot",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorIsRoot",
            targets: ["IsRootPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "IsRootPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/IsRootPlugin"),
        .testTarget(
            name: "IsRootPluginTests",
            dependencies: ["IsRootPlugin"],
            path: "ios/Tests/IsRootPluginTests")
    ]
)
