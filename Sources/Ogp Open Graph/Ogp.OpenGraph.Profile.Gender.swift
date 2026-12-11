extension Ogp.OpenGraph.Profile {

    public enum Gender: Sendable, Hashable, CaseIterable {

        case male

        case female
    }
}

extension Ogp.OpenGraph.Profile.Gender: CustomStringConvertible {

    public var description: String {
        switch self {
        case .male: "male"
        case .female: "female"
        }
    }
}

extension Ogp.OpenGraph.Profile.Gender {

    public init?(_ content: some StringProtocol) {
        guard let value = Self.allCases.first(where: { $0.description == content }) else { return nil }
        self = value
    }
}
