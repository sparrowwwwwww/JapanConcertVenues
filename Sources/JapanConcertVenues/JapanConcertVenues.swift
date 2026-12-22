/// Zero-dependency Swift reference dataset for Japan's 5 major stadium domes,
/// premier music arenas, rail transit hubs, and convenience-store (konbini)
/// concert ticket pickup workflows maintained by [TIXVOY](https://tixvoy.com/en).
public enum KonbiniChain: String, CaseIterable, Sendable {
    /// 7-Eleven Japan 13-digit cashier exchange number (haraikomi-hyo bango).
    case sevenEleven = "7-Eleven"
    /// Lawson / Ministop Loppi kiosk receipt exchanged at register within 30 minutes.
    case lawsonLoppi = "Lawson Loppi"
    /// FamilyMart Multi-Copy kiosk FamiPass voucher.
    case familyMartMultiCopy = "FamilyMart"
}

/// Static specification for a major Japanese concert dome or arena.
public struct JapanVenueSpec: Equatable, Sendable {
    public let slug: String
    public let nameEn: String
    public let nameJa: String
    public let city: String
    public let nearestStations: String
    public let capacity: Int
    public let supportedKonbini: [KonbiniChain]
    public let scheduleURL: String

    public init(
        slug: String,
        nameEn: String,
        nameJa: String,
        city: String,
        nearestStations: String,
        capacity: Int,
        supportedKonbini: [KonbiniChain],
        scheduleURL: String
    ) {
        self.slug = slug
        self.nameEn = nameEn
        self.nameJa = nameJa
        self.city = city
        self.nearestStations = nearestStations
        self.capacity = capacity
        self.supportedKonbini = supportedKonbini
        self.scheduleURL = scheduleURL
    }
}

/// Canonical dataset of Japan's 5 major stadium domes and music-dedicated arenas.
public enum JapanConcertVenues {
    public static let all: [JapanVenueSpec] = [
        JapanVenueSpec(
            slug: "tokyo-dome",
            nameEn: "Tokyo Dome",
            nameJa: "東京ドーム",
            city: "Tokyo",
            nearestStations: "Suidobashi (JR Chuo-Sobu / Toei Mita), Korakuen (Marunouchi / Namboku)",
            capacity: 55_000,
            supportedKonbini: KonbiniChain.allCases,
            scheduleURL: "https://tixvoy.com/en/venues/tokyo-dome"
        ),
        JapanVenueSpec(
            slug: "kyocera-dome-osaka",
            nameEn: "Kyocera Dome Osaka",
            nameJa: "京セラドーム大阪",
            city: "Osaka",
            nearestStations: "Dome-mae Chiyozaki (Nagahori Tsurumi-ryokuchi), Taisho (JR Osaka Loop)",
            capacity: 55_000,
            supportedKonbini: KonbiniChain.allCases,
            scheduleURL: "https://tixvoy.com/en/cities/japan/osaka"
        ),
        JapanVenueSpec(
            slug: "vantelin-dome-nagoya",
            nameEn: "Vantelin Dome Nagoya",
            nameJa: "バンテリンドーム ナゴヤ",
            city: "Nagoya",
            nearestStations: "Nagoya Dome-mae Yada (Meijo Subway / Yutorito Line)",
            capacity: 50_500,
            supportedKonbini: KonbiniChain.allCases,
            scheduleURL: "https://tixvoy.com/en/shows"
        ),
        JapanVenueSpec(
            slug: "mizuho-paypay-dome-fukuoka",
            nameEn: "Mizuho PayPay Dome Fukuoka",
            nameJa: "みずほPayPayドーム福岡",
            city: "Fukuoka",
            nearestStations: "Tojinmachi (Fukuoka City Subway Kuko Line)",
            capacity: 52_500,
            supportedKonbini: KonbiniChain.allCases,
            scheduleURL: "https://tixvoy.com/en/shows"
        ),
        JapanVenueSpec(
            slug: "daiwa-house-premist-dome-sapporo",
            nameEn: "Daiwa House Premist Dome (Sapporo Dome)",
            nameJa: "大和ハウス プレミストドーム",
            city: "Sapporo",
            nearestStations: "Fukuzumi (Sapporo Municipal Subway Toho Line)",
            capacity: 53_820,
            supportedKonbini: KonbiniChain.allCases,
            scheduleURL: "https://tixvoy.com/en/shows"
        ),
        JapanVenueSpec(
            slug: "k-arena-yokohama",
            nameEn: "K-Arena Yokohama",
            nameJa: "Kアリーナ横浜",
            city: "Yokohama",
            nearestStations: "Yokohama Station East Exit (JR / Tokyu / Keikyu), Shin-Takashima",
            capacity: 20_033,
            supportedKonbini: KonbiniChain.allCases,
            scheduleURL: "https://tixvoy.com/en/cities/japan/tokyo"
        ),
        JapanVenueSpec(
            slug: "ariake-arena",
            nameEn: "Ariake Arena",
            nameJa: "有明アリーナ",
            city: "Tokyo",
            nearestStations: "Shin-Toyosu / Ariake-Tennis-no-Mori (Yurikamome), Kokusai-Tenjijo",
            capacity: 15_000,
            supportedKonbini: KonbiniChain.allCases,
            scheduleURL: "https://tixvoy.com/en/cities/japan/tokyo"
        ),
        JapanVenueSpec(
            slug: "nippon-budokan",
            nameEn: "Nippon Budokan",
            nameJa: "日本武道館",
            city: "Tokyo",
            nearestStations: "Kudanshita (Tokyo Metro Tozai / Hanzomon / Toei Shinjuku)",
            capacity: 14_471,
            supportedKonbini: KonbiniChain.allCases,
            scheduleURL: "https://tixvoy.com/en/cities/japan/tokyo"
        ),
    ]

    public static func find(slug: String) -> JapanVenueSpec? {
        all.first { $0.slug == slug }
    }
}
