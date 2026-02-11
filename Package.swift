// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "MindBridgeGo",
    platforms: [
        .iOS("18.0")
    ],
    products: [
        .iOSApplication(
            name: "MindBridgeGo",
            targets: ["MindBridgeGo"],
            displayVersion: "1.0",
            bundleVersion: "1",
            appIcon: .placeholder(icon: .brain),
            accentColor: .presetColor(.indigo),
            supportedDeviceFamilies: [.pad, .phone],
            supportedInterfaceOrientations: [
                .portrait,
                .landscapeRight,
                .landscapeLeft
            ]
        )
    ],
    targets: [
        .executableTarget(
            name: "MindBridgeGo",
            path: "Sources"
        )
    ]
)
