// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "CounterApp",
    platforms: [
        .macOS(.v12)
    ],
    products: [
        .executable(
            name: "CounterApp",
            targets: ["CounterApp"]
        )
    ],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "CounterApp",
            dependencies: [],
            path: "Sources"
        )
    ]
)
