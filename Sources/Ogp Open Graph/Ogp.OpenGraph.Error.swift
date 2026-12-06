extension Ogp.OpenGraph {

    public enum Error: Swift::Error, Sendable, Hashable {

        /// A required property (`og:title`, `og:type`, `og:image` or `og:url`) is absent.
        case missing(String)

        /// A property that takes one value appears again.
        case duplicate(String)

        /// A structured property such as `og:image:width` appears before the property it belongs to.
        case orphan(String)

        /// A content does not have the form its property requires.
        case invalid(property: String, content: String)
    }
}
