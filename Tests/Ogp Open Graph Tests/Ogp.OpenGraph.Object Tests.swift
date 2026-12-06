import Ogp_Open_Graph
import Testing

enum `Ogp.OpenGraph.Object Tests` {}

extension `Ogp.OpenGraph.Object Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `Ogp.OpenGraph.Object Tests` {
    static func uri(_ string: String) throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
        try IETF.RFC.`3986`.URI(string)
    }

    static func pairs(_ list: [(String, String)]) -> [Ogp.OpenGraph.Pair] {
        list.map { Ogp.OpenGraph.Pair($0.0, $0.1) }
    }

    static func refusal(_ list: [(String, String)]) -> Ogp.OpenGraph.Error? {
        do throws(Ogp.OpenGraph.Error) {
            _ = try Ogp.OpenGraph.Object(pairs: pairs(list))
            return nil
        } catch {
            return error
        }
    }

    static let basic: [(String, String)] = [
        ("og:title", "T"),
        ("og:type", "website"),
        ("og:image", "https://example.com/a.png"),
        ("og:url", "https://example.com/"),
    ]
}

extension `Ogp.OpenGraph.Object Tests`.Test.Unit {

    @Test
    func `a page with an image writes the image's structured properties after it`() throws {
        let object = Ogp.OpenGraph.Object(
            title: "The Rock",
            kind: .website,
            images: [
                Ogp.OpenGraph.Image(
                    try `Ogp.OpenGraph.Object Tests`.uri("https://example.com/rock.jpg"),
                    secureURL: try `Ogp.OpenGraph.Object Tests`.uri("https://secure.example.com/rock.jpg"),
                    type: try IETF.RFC.`2045`.ContentType("image/jpeg"),
                    width: 400,
                    height: 300,
                    alt: "A shiny red apple with a bite taken out"
                ),
                Ogp.OpenGraph.Image(try `Ogp.OpenGraph.Object Tests`.uri("https://example.com/rock2.jpg")),
            ],
            url: try `Ogp.OpenGraph.Object Tests`.uri("https://www.imdb.com/title/tt0117500/"),
            description: "Sean Connery found fame and fortune.",
            determiner: .the,
            locale: try Ogp.OpenGraph.Locale("en_GB"),
            alternateLocales: [try Ogp.OpenGraph.Locale("fr_FR"), try Ogp.OpenGraph.Locale("es_ES")],
            siteName: "IMDb"
        )
        #expect(
            object.pairs
                == `Ogp.OpenGraph.Object Tests`.pairs([
                    ("og:title", "The Rock"),
                    ("og:type", "website"),
                    ("og:image", "https://example.com/rock.jpg"),
                    ("og:image:secure_url", "https://secure.example.com/rock.jpg"),
                    ("og:image:type", "image/jpeg"),
                    ("og:image:width", "400"),
                    ("og:image:height", "300"),
                    ("og:image:alt", "A shiny red apple with a bite taken out"),
                    ("og:image", "https://example.com/rock2.jpg"),
                    ("og:url", "https://www.imdb.com/title/tt0117500/"),
                    ("og:description", "Sean Connery found fame and fortune."),
                    ("og:determiner", "the"),
                    ("og:locale", "en_GB"),
                    ("og:locale:alternate", "fr_FR"),
                    ("og:locale:alternate", "es_ES"),
                    ("og:site_name", "IMDb"),
                ])
        )
        #expect(try Ogp.OpenGraph.Object(pairs: object.pairs) == object)
    }

    @Test
    func `an article writes its properties after the optional metadata`() throws {
        let article = Ogp.OpenGraph.Article(
            publishedTime: try ISO.`8601`.DateTime(year: 2026, month: 11, day: 30, hour: 9, minute: 15),
            authors: [
                try `Ogp.OpenGraph.Object Tests`.uri("https://example.com/people/ada"),
                try `Ogp.OpenGraph.Object Tests`.uri("https://example.com/people/grace"),
            ],
            section: "Technology",
            tags: ["swift", "open graph"]
        )
        let object = Ogp.OpenGraph.Object(
            title: "Typed metadata",
            kind: .article(article),
            images: [Ogp.OpenGraph.Image(try `Ogp.OpenGraph.Object Tests`.uri("https://example.com/cover.png"))],
            url: try `Ogp.OpenGraph.Object Tests`.uri("https://example.com/typed-metadata"),
            audio: [
                Ogp.OpenGraph.Audio(
                    try `Ogp.OpenGraph.Object Tests`.uri("https://example.com/read-aloud.mp3"),
                    type: try IETF.RFC.`2045`.ContentType("audio/mpeg")
                )
            ]
        )
        #expect(
            object.pairs
                == `Ogp.OpenGraph.Object Tests`.pairs([
                    ("og:title", "Typed metadata"),
                    ("og:type", "article"),
                    ("og:image", "https://example.com/cover.png"),
                    ("og:url", "https://example.com/typed-metadata"),
                    ("og:audio", "https://example.com/read-aloud.mp3"),
                    ("og:audio:type", "audio/mpeg"),
                    ("article:published_time", "2026-11-30T09:15:00Z"),
                    ("article:author", "https://example.com/people/ada"),
                    ("article:author", "https://example.com/people/grace"),
                    ("article:section", "Technology"),
                    ("article:tag", "swift"),
                    ("article:tag", "open graph"),
                ])
        )
        #expect(try Ogp.OpenGraph.Object(pairs: object.pairs) == object)
    }

    @Test
    func `a profile and a book read back as themselves`() throws {
        let image = Ogp.OpenGraph.Image(try `Ogp.OpenGraph.Object Tests`.uri("https://example.com/a.png"))
        let url = try `Ogp.OpenGraph.Object Tests`.uri("https://example.com/")
        let profile = Ogp.OpenGraph.Object(
            title: "Ada",
            kind: .profile(Ogp.OpenGraph.Profile(firstName: "Ada", lastName: "Lovelace", username: "ada", gender: .female)),
            images: [image],
            url: url
        )
        let book = Ogp.OpenGraph.Object(
            title: "Notes",
            kind: .book(
                Ogp.OpenGraph.Book(
                    authors: [url],
                    isbn: "978-3-16-148410-0",
                    releaseDate: try ISO.`8601`.DateTime(year: 1843, month: 9, day: 1),
                    tags: ["engines"]
                )
            ),
            images: [image],
            url: url,
            videos: [Ogp.OpenGraph.Video(url, width: 640, height: 480)]
        )
        #expect(try Ogp.OpenGraph.Object(pairs: profile.pairs) == profile)
        #expect(try Ogp.OpenGraph.Object(pairs: book.pairs) == book)
    }

    @Test
    func `reading pairs back groups structured properties under the image before them`() throws {
        let object = try Ogp.OpenGraph.Object(
            pairs: `Ogp.OpenGraph.Object Tests`.pairs([
                ("article:tag", "early"),
                ("og:title", "Read"),
                ("og:image", "https://example.com/1.png"),
                ("og:image:width", "1200"),
                ("og:image:url", "https://example.com/2.png"),
                ("og:image:height", "630"),
                ("twitter:card", "summary"),
                ("og:url", "https://example.com/read"),
                ("og:type", "article"),
                ("og:determiner", ""),
                ("article:published_time", "2026-11-30T10:00:00+01:00"),
                ("profile:username", "not an article property"),
            ])
        )
        #expect(object.title == "Read")
        #expect(object.images.map(\.url.description) == ["https://example.com/1.png", "https://example.com/2.png"])
        #expect(object.images.map(\.width) == [1200, nil])
        #expect(object.images.map(\.height) == [nil, 630])
        #expect(object.determiner == .blank)
        guard case .article(let article) = object.kind else {
            Issue.record("not an article")
            return
        }
        #expect(article.tags == ["early"])
        #expect(article.publishedTime == (try ISO.`8601`.DateTime(year: 2026, month: 11, day: 30, hour: 9)))
    }
}

extension `Ogp.OpenGraph.Object Tests`.Test.`Edge Case` {

    @Test
    func `each required property is refused when absent`() {
        for (index, property) in ["og:title", "og:type", "og:image", "og:url"].enumerated() {
            var list = `Ogp.OpenGraph.Object Tests`.basic
            list.remove(at: index)
            #expect(`Ogp.OpenGraph.Object Tests`.refusal(list) == .missing(property))
        }
    }

    @Test
    func `a second value of a single property, or of one image's property, is refused`() {
        #expect(`Ogp.OpenGraph.Object Tests`.refusal(`Ogp.OpenGraph.Object Tests`.basic + [("og:title", "U")]) == .duplicate("og:title"))
        #expect(
            `Ogp.OpenGraph.Object Tests`.refusal(`Ogp.OpenGraph.Object Tests`.basic + [("og:type", "article")])
                == .duplicate("og:type")
        )
        #expect(
            `Ogp.OpenGraph.Object Tests`.refusal(
                `Ogp.OpenGraph.Object Tests`.basic + [("og:image:width", "1"), ("og:image:width", "2")]
            ) == .duplicate("og:image:width")
        )
    }

    @Test
    func `a structured property before its image is refused`() {
        #expect(
            `Ogp.OpenGraph.Object Tests`.refusal([("og:image:width", "1")] + `Ogp.OpenGraph.Object Tests`.basic)
                == .orphan("og:image:width")
        )
        #expect(
            `Ogp.OpenGraph.Object Tests`.refusal(`Ogp.OpenGraph.Object Tests`.basic + [("og:video:type", "video/mp4")])
                == .orphan("og:video:type")
        )
    }

    @Test(arguments: [
        ("og:image:width", "-1"),
        ("og:image:width", "12px"),
        ("og:image:height", ""),
        ("og:locale", "e"),
        ("og:locale", "en-US"),
        ("og:determiner", "some"),
        ("og:image:type", "png"),
        ("og:url", "https://exa mple.com/"),
    ])
    func `a content without its property's form is refused`(_ property: String, _ content: String) {
        let list = `Ogp.OpenGraph.Object Tests`.basic.filter { $0.0 != property } + [(property, content)]
        #expect(`Ogp.OpenGraph.Object Tests`.refusal(list) == .invalid(property: property, content: content))
    }

    @Test
    func `an unmodelled type is kept by name, its properties skipped`() throws {
        var list = `Ogp.OpenGraph.Object Tests`.basic
        list[1] = ("og:type", "video.movie")
        list.append(("video:duration", "100"))
        let object = try Ogp.OpenGraph.Object(pairs: `Ogp.OpenGraph.Object Tests`.pairs(list))
        #expect(object.kind == .other("video.movie"))
        #expect(object.pairs == `Ogp.OpenGraph.Object Tests`.pairs(list.dropLast()))
    }
}
