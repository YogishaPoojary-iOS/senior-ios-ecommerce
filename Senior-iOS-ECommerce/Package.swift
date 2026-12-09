// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "SeniorIOSECommerce",
    platforms: [.iOS(.v16)],
    products: [
        .library(name: "ECommerceDomain", targets: ["ECommerceDomain"]),
        .library(name: "ECommerceData", targets: ["ECommerceData"]),
        .library(name: "ECommercePresentation", targets: ["ECommercePresentation"]),
        .library(name: "ECommerceUIKit", targets: ["ECommerceUIKit"])
    ],
    targets: [
        .target(name: "ECommerceDomain"),
        .target(name: "ECommerceData", dependencies: ["ECommerceDomain"]),
        .target(name: "ECommercePresentation", dependencies: ["ECommerceDomain", "ECommerceData"]),
        .target(name: "ECommerceUIKit", dependencies: ["ECommerceDomain"]),
        .testTarget(name: "ECommerceDomainTests", dependencies: ["ECommerceDomain"]),
        .testTarget(name: "ECommerceDataTests", dependencies: ["ECommerceDomain", "ECommerceData"])
    ]
)
