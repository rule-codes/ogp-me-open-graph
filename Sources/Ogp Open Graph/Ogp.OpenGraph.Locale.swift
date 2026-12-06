extension Ogp.OpenGraph {

    /// A locale in the protocol's form `language_TERRITORY`, such as `en_US`: an RFC 5646 tag of a
    /// language and, optionally, a region, written with an underscore in place of the hyphen.
    public struct Locale: Sendable, Hashable {

        public let tag: IETF.RFC.`5646`.Tag

        /// Refuses a tag with a script, variant, extension or private use subtag, which the
        /// protocol's form cannot carry.
        public init(_ tag: IETF.RFC.`5646`.Tag) throws(Ogp.OpenGraph.Locale.Error) {
            guard tag.script == nil, tag.variants.isEmpty, tag.extensions.isEmpty, tag.privateUse.isEmpty
            else { throw .form(tag) }
            self.tag = tag
        }

        /// Reads the protocol's form; a hyphen is refused, as the form separates with an underscore.
        public init(_ text: some StringProtocol) throws(Ogp.OpenGraph.Locale.Error) {
            guard !text.utf8.contains(0x2D) else { throw .hyphen(String(text)) }
            let subtags = text.split(separator: "_", omittingEmptySubsequences: false)
            let tag: IETF.RFC.`5646`.Tag
            do throws(IETF.RFC.`5646`.Error) {
                tag = try IETF.RFC.`5646`.Tag(subtags.joined(separator: "-"))
            } catch {
                throw .tag(error)
            }
            try self.init(tag)
        }
    }
}

extension Ogp.OpenGraph.Locale: CustomStringConvertible {

    public var description: String {
        tag.value.split(separator: "-").joined(separator: "_")
    }
}
