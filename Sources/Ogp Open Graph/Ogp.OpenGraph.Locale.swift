extension Ogp.OpenGraph {

    public struct Locale: Sendable, Hashable {

        public let tag: IETF.RFC.`5646`.Tag

        public init(_ tag: IETF.RFC.`5646`.Tag) throws(Ogp.OpenGraph.Locale.Error) {
            guard tag.script == nil, tag.variants.isEmpty, tag.extensions.isEmpty, tag.privateUse.isEmpty
            else { throw .form(tag) }
            self.tag = tag
        }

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
