extension Ogp.OpenGraph {

    public enum Kind: Sendable, Hashable {

        case website

        case article(Ogp.OpenGraph.Article)

        case book(Ogp.OpenGraph.Book)

        case profile(Ogp.OpenGraph.Profile)

        case other(String)
    }
}

extension Ogp.OpenGraph.Kind {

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
