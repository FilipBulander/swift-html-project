// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "swift-html-website",
    platforms: [
        .macOS(.v13)
    ],
    dependencies: [
        .package(url: "https://github.com/pointfreeco/swift-html.git", from: "0.5.0"),
        .package(url: "https://github.com/vapor/vapor.git", from: "4.89.0"),
        .package(url: "https://github.com/pointfreeco/swift-html-vapor.git", from: "0.3.0")
    ],
    targets: [
        .executableTarget(
            name: "App",
            dependencies: [
                .product(name: "Html", package: "swift-html"),
                .product(name: "Vapor", package: "vapor"),
                .product(name: "HtmlVaporSupport", package: "swift-html-vapor")
            ]
        )
    ]
)

