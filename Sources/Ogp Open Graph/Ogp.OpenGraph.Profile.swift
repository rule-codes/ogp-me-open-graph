extension Ogp.OpenGraph {

    /// The `profile` object type and its `profile:` properties.
    public struct Profile: Sendable, Hashable {

        public var firstName: String?

        public var lastName: String?

        public var username: String?

        public var gender: Gender?

        public init(
            firstName: String? = nil,
            lastName: String? = nil,
            username: String? = nil,
            gender: Gender? = nil
        ) {
            self.firstName = firstName
            self.lastName = lastName
            self.username = username
            self.gender = gender
        }
    }
}
