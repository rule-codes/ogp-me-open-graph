extension Ogp.OpenGraph {

    /// The object type, `og:type`, with the properties of its namespace.
    public enum Kind: Sendable, Hashable {

        case website

        case article(Ogp.OpenGraph.Article)

        case book(Ogp.OpenGraph.Book)

        case profile(Ogp.OpenGraph.Profile)

        /// A type this package does not model, such as `video.movie`, by its `og:type` content.
        /// Its properties are not read. A name this package models is read back as its own case.
        case other(String)
    }
}

extension Ogp.OpenGraph.Kind {

    /// The `og:type` content.
    public var name: String {
        switch self {
        case .website: "website"
        case .article: "article"
        case .book: "book"
        case .profile: "profile"
        case .other(let name): name
        }
    }
}
