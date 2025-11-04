import Vapor
import Html
import HtmlVaporSupport

// Shared CSS styles
let sharedStyles = """
    body {
        font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;
        max-width: 800px;
        margin: 0 auto;
        padding: 20px;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        min-height: 100vh;
    }
    .container {
        background: white;
        border-radius: 10px;
        padding: 40px;
        box-shadow: 0 10px 30px rgba(0,0,0,0.2);
    }
    h1 {
        color: #667eea;
        margin-bottom: 20px;
    }
    p {
        line-height: 1.6;
        color: #333;
    }
    .nav {
        margin-bottom: 30px;
    }
    .nav a {
        color: #667eea;
        text-decoration: none;
        margin-right: 20px;
        font-weight: 500;
    }
    .nav a:hover {
        text-decoration: underline;
    }
"""

// Shared navigation component
let navigation = Node.nav(
    .a(attributes: [.href("/")], "Home"),
    .a(attributes: [.href("/about")], "About"),
    .a(attributes: [.href("/contact")], "Contact")
)

// Helper function to create a page
func page(title: String, content: Node) -> Node {
    return Node.document(
        .html(
            .head(
                .title(title),
                .meta(attributes: [.charset(.utf8)]),
                .style(unsafe: sharedStyles)
            ),
            .body(
                .div(attributes: [.class("container")],
                    navigation,
                    content
                )
            )
        )
    )
}

@main
enum EntryPoint {
    static func main() throws {
        let app = try Application(.detect())
        defer { app.shutdown() }

        // Home page route
        app.get { req -> Node in
            return page(
                title: "Welcome to My Swift Website",
                content: .fragment([
                    .h1("Welcome to My Swift Website"),
                    .p("This website is built entirely with Swift using the swift-html library!"),
                    .p("swift-html provides a type-safe, compile-time checked way to build HTML documents."),
                    .h2("Features"),
                    .ul(
                        .li("Type-safe HTML generation"),
                        .li("Compile-time validation"),
                        .li("Transformable and extensible"),
                        .li("No runtime template errors")
                    )
                ])
            )
        }

        // About page route
        app.get("about") { req -> Node in
            return page(
                title: "About - My Swift Website",
                content: .fragment([
                    .h1("About"),
                    .p("This website demonstrates the power of swift-html, a Swift DSL for building type-safe HTML documents."),
                    .p("Built with:"),
                    .ul(
                        .li("Swift"),
                        .li("Vapor (Web Framework)"),
                        .li("swift-html (HTML DSL)")
                    )
                ])
            )
        }

        // Contact page route
        app.get("contact") { req -> Node in
            return page(
                title: "Contact - My Swift Website",
                content: .fragment([
                    .h1("Contact"),
                    .p("Get in touch with us!"),
                    .p("Email: hello@swiftsite.com"),
                    .p("Built with Swift and swift-html 🚀")
                ])
            )
        }

        try app.run()
    }
}

