extension Ogp.OpenGraph.Locale {

    public enum Error: Swift::Error, Sendable, Equatable {

        /// The text is not an RFC 5646 tag once its underscores are read as hyphens.
        case tag(IETF.RFC.`5646`.Error)

        /// The tag has a subtag other than language and region.
        case form(IETF.RFC.`5646`.Tag)

        /// The text separates with a hyphen, not an underscore.
        case hyphen(String)
    }
}
