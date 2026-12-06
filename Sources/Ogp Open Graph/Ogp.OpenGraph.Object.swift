extension Ogp.OpenGraph {

    /// The Open Graph metadata of one page.
    public struct Object: Sendable, Hashable {

        public var title: String

        public var kind: Ogp.OpenGraph.Kind

        /// The images, first the preferred one; the protocol requires at least one.
        public var images: [Ogp.OpenGraph.Image]

        public var url: IETF.RFC.`3986`.URI

        public var description: String?

        public var determiner: Ogp.OpenGraph.Determiner?

        public var locale: Ogp.OpenGraph.Locale?

        public var alternateLocales: [Ogp.OpenGraph.Locale]

        public var siteName: String?

        public var audio: [Ogp.OpenGraph.Audio]

        public var videos: [Ogp.OpenGraph.Video]

        public init(
            title: String,
            kind: Ogp.OpenGraph.Kind,
            images: [Ogp.OpenGraph.Image],
            url: IETF.RFC.`3986`.URI,
            description: String? = nil,
            determiner: Ogp.OpenGraph.Determiner? = nil,
            locale: Ogp.OpenGraph.Locale? = nil,
            alternateLocales: [Ogp.OpenGraph.Locale] = [],
            siteName: String? = nil,
            audio: [Ogp.OpenGraph.Audio] = [],
            videos: [Ogp.OpenGraph.Video] = []
        ) {
            self.title = title
            self.kind = kind
            self.images = images
            self.url = url
            self.description = description
            self.determiner = determiner
            self.locale = locale
            self.alternateLocales = alternateLocales
            self.siteName = siteName
            self.audio = audio
            self.videos = videos
        }
    }
}
