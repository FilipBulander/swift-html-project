# Swift HTML Website

A modern website built with Swift using the [swift-html](https://github.com/pointfreeco/swift-html) library and Vapor web framework.

## Features

- 🎨 Type-safe HTML generation
- ✅ Compile-time validation
- 🚀 Fast and modern web framework (Vapor)
- 📦 Easy to extend and transform

## Prerequisites

- Swift 5.9 or later
- macOS 13.0 or later (for running the server)
- Xcode Command Line Tools

## Installation

1. Clone or navigate to this directory:
```bash
cd swift-html-website
```

2. Build the project:
```bash
swift build
```

3. Run the server:
```bash
swift run App
```

The server will start on `http://localhost:8080`

## Available Routes

- `/` - Home page
- `/about` - About page
- `/contact` - Contact page

## Project Structure

```
swift-html-website/
├── Package.swift          # Swift Package Manager configuration
├── Sources/
│   └── App/
│       └── main.swift     # Main server code with routes
└── README.md             # This file
```

## How It Works

This project uses:

1. **swift-html**: A DSL for building type-safe HTML documents in Swift
2. **Vapor**: A powerful web framework for Swift
3. **swift-html-vapor**: Integration between swift-html and Vapor

The HTML is generated using Swift's type system, which means:
- Invalid HTML won't compile
- You get autocomplete and type checking
- You can transform HTML documents programmatically
- No runtime template errors

## Example HTML Generation

```swift
let html = Node.document(
    .html(
        .head(
            .title("My Page")
        ),
        .body(
            .h1("Hello, World!"),
            .p("This is a paragraph.")
        )
    )
)
```

## Learn More

- [swift-html Documentation](https://github.com/pointfreeco/swift-html)
- [Vapor Documentation](https://docs.vapor.codes)
- [Point-Free Episodes on HTML DSL](https://www.pointfree.co/episodes/ep28-an-html-dsl)

## License

MIT

