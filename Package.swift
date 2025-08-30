// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "LocalizedLogin",
    // プラットフォームを指定します (例: iOS 15以上をサポートする場合)
    platforms: [
        .iOS(.v15),
        .macOS(.v12) // 必要に応じて追加
    ],
    products: [
        .library(
            name: "LocalizedLogin",
            targets: ["LocalizedLogin"]),
    ],
    // ... (dependenciesなどは省略)
    targets: [
        .target(
            name: "LocalizedLogin"),
        .testTarget(
            name: "LocalizedLoginTests",
            dependencies: ["LocalizedLogin"]),
    ]
)
