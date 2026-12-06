extension Ogp.OpenGraph {

    /// The word before the title in a sentence: `og:determiner`.
    public enum Determiner: Sendable, Hashable, CaseIterable {

        case a

        case an

        case the

        /// No word; written as the empty content.
        case blank

        /// The consumer chooses between `a` and `an`.
        case auto
    }
}

extension Ogp.OpenGraph.Determiner: CustomStringConvertible {

    /// The `og:determiner` content.
    public var description: String {
        switch self {
        case .a: "a"
        case .an: "an"
        case .the: "the"
        case .blank: ""
        case .auto: "auto"
        }
    }
}

extension Ogp.OpenGraph.Determiner {

    /// Reads an `og:determiner` content; nil for any other text.
    public init?(_ content: some StringProtocol) {
        guard let value = Self.allCases.first(where: { $0.description == content }) else { return nil }
        self = value
    }
}
