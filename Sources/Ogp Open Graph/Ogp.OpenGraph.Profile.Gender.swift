extension Ogp.OpenGraph.Profile {

    /// `profile:gender`, whose values the protocol fixes as `male` and `female`.
    public enum Gender: Sendable, Hashable, CaseIterable {

        case male

        case female
    }
}

extension Ogp.OpenGraph.Profile.Gender: CustomStringConvertible {

    /// The `profile:gender` content.
    public var description: String {
        switch self {
        case .male: "male"
        case .female: "female"
        }
    }
}

extension Ogp.OpenGraph.Profile.Gender {

    /// Reads a `profile:gender` content; nil for any other text.
    public init?(_ content: some StringProtocol) {
        guard let value = Self.allCases.first(where: { $0.description == content }) else { return nil }
        self = value
    }
}
