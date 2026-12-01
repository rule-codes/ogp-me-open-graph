extension Ogp {

    /// The Open Graph metadata of one page.
    public struct Object: Sendable, Hashable {

        public var title: String

        public var kind: Ogp.Kind

        /// The images, first the preferred one; the protocol requires at least one.
        public var images: [Ogp.Image]

        public var url: IETF.RFC.`3986`.URI

        public var description: String?

        public var determiner: Ogp.Determiner?

        public var locale: Ogp.Locale?

        public var alternateLocales: [Ogp.Locale]

        public var siteName: String?

        public var audio: [Ogp.Audio]

        public var videos: [Ogp.Video]

        public init(
            title: String,
            kind: Ogp.Kind,
            images: [Ogp.Image],
            url: IETF.RFC.`3986`.URI,
            description: String? = nil,
            determiner: Ogp.Determiner? = nil,
            locale: Ogp.Locale? = nil,
            alternateLocales: [Ogp.Locale] = [],
            siteName: String? = nil,
            audio: [Ogp.Audio] = [],
            videos: [Ogp.Video] = []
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
