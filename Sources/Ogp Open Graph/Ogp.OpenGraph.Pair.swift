extension Ogp.OpenGraph {

    /// One `<meta property="…" content="…">` element of a page's head.
    public struct Pair: Sendable, Hashable {

        public var property: String

        public var content: String

        public init(_ property: String, _ content: String) {
            self.property = property
            self.content = content
        }
    }
}
