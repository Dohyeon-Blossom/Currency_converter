import SwiftUI
import UIKit

// MARK: - Optional Default Korea Eximbank API Key
// 빌드 전에 미리 넣고 싶다면 아래에 입력하거나, 비워두고 앱 내 [설정]에서 직접 입력할 수 있습니다.
private let defaultEximAuthKey = ""

// MARK: - App Entry Point
@main
struct CurrencyCalcApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(.dark)
        }
    }
}

// MARK: - Flag Presentation Style
enum FlagRenderStyle: Equatable {
    case fillCenter
    case fillLeading
    case fitOnColor(Color)
}

// MARK: - Currency Model & Catalog
struct CurrencyInfo: Identifiable, Hashable {
    var id: String { code }
    let code: String
    let isoCode: String
    let nameKR: String
    let nameEN: String
    let flag: String
    let isZeroDecimal: Bool
    let flagStyle: FlagRenderStyle

    static func == (lhs: CurrencyInfo, rhs: CurrencyInfo) -> Bool {
        lhs.code == rhs.code
    }
    func hash(into hasher: inout Hasher) {
        hasher.combine(code)
    }
}

enum CurrencyCatalog {
    static let all: [CurrencyInfo] = [
        CurrencyInfo(code: "KRW", isoCode: "kr", nameKR: "대한민국 원", nameEN: "South Korean Won", flag: "🇰🇷", isZeroDecimal: true, flagStyle: .fitOnColor(.white)),
        CurrencyInfo(code: "USD", isoCode: "us", nameKR: "미국 달러", nameEN: "US Dollar", flag: "🇺🇸", isZeroDecimal: false, flagStyle: .fillLeading),
        CurrencyInfo(code: "CNY", isoCode: "cn", nameKR: "중국 위안화", nameEN: "Chinese Yuan", flag: "🇨🇳", isZeroDecimal: false, flagStyle: .fillLeading),
        CurrencyInfo(code: "EUR", isoCode: "eu", nameKR: "유로", nameEN: "Euro", flag: "🇪🇺", isZeroDecimal: false, flagStyle: .fitOnColor(Color(red: 0.0, green: 0.20, blue: 0.60))),
        CurrencyInfo(code: "JPY", isoCode: "jp", nameKR: "일본 엔화", nameEN: "Japanese Yen", flag: "🇯🇵", isZeroDecimal: true, flagStyle: .fitOnColor(.white)),
        CurrencyInfo(code: "VND", isoCode: "vn", nameKR: "베트남 동", nameEN: "Vietnamese Dong", flag: "🇻🇳", isZeroDecimal: true, flagStyle: .fitOnColor(Color(red: 0.85, green: 0.15, blue: 0.11))),
        CurrencyInfo(code: "THB", isoCode: "th", nameKR: "태국 바트", nameEN: "Thai Baht", flag: "🇹🇭", isZeroDecimal: false, flagStyle: .fillCenter),
        CurrencyInfo(code: "RUB", isoCode: "ru", nameKR: "러시아 루블", nameEN: "Russian Ruble", flag: "🇷🇺", isZeroDecimal: false, flagStyle: .fillCenter),
        CurrencyInfo(code: "PHP", isoCode: "ph", nameKR: "필리핀 페소", nameEN: "Philippine Peso", flag: "🇵🇭", isZeroDecimal: false, flagStyle: .fillLeading),
        CurrencyInfo(code: "HKD", isoCode: "hk", nameKR: "홍콩 달러", nameEN: "Hong Kong Dollar", flag: "🇭🇰", isZeroDecimal: false, flagStyle: .fitOnColor(Color(red: 0.87, green: 0.16, blue: 0.06))),
        CurrencyInfo(code: "UZS", isoCode: "uz", nameKR: "우즈베키스탄 숨", nameEN: "Uzbekistan Som", flag: "🇺🇿", isZeroDecimal: true, flagStyle: .fillCenter),
        CurrencyInfo(code: "TWD", isoCode: "tw", nameKR: "신 타이완 달러", nameEN: "New Taiwan Dollar", flag: "🇹🇼", isZeroDecimal: false, flagStyle: .fillLeading),
        CurrencyInfo(code: "GBP", isoCode: "gb", nameKR: "영국 파운드", nameEN: "British Pound", flag: "🇬🇧", isZeroDecimal: false, flagStyle: .fillCenter),
        CurrencyInfo(code: "CAD", isoCode: "ca", nameKR: "캐나다 달러", nameEN: "Canadian Dollar", flag: "🇨🇦", isZeroDecimal: false, flagStyle: .fillCenter),
        CurrencyInfo(code: "AUD", isoCode: "au", nameKR: "호주 달러", nameEN: "Australian Dollar", flag: "🇦🇺", isZeroDecimal: false, flagStyle: .fillLeading),
        CurrencyInfo(code: "CHF", isoCode: "ch", nameKR: "스위스 프랑", nameEN: "Swiss Franc", flag: "🇨🇭", isZeroDecimal: false, flagStyle: .fitOnColor(Color(red: 0.84, green: 0.17, blue: 0.12))),
        CurrencyInfo(code: "SGD", isoCode: "sg", nameKR: "싱가포르 달러", nameEN: "Singapore Dollar", flag: "🇸🇬", isZeroDecimal: false, flagStyle: .fillLeading),
        CurrencyInfo(code: "MYR", isoCode: "my", nameKR: "말레이시아 링깃", nameEN: "Malaysian Ringgit", flag: "🇲🇾", isZeroDecimal: false, flagStyle: .fillLeading),
        CurrencyInfo(code: "IDR", isoCode: "id", nameKR: "인도네시아 루피아", nameEN: "Indonesian Rupiah", flag: "🇮🇩", isZeroDecimal: true, flagStyle: .fillCenter),
        CurrencyInfo(code: "NZD", isoCode: "nz", nameKR: "뉴질랜드 달러", nameEN: "New Zealand Dollar", flag: "🇳🇿", isZeroDecimal: false, flagStyle: .fillLeading),
        CurrencyInfo(code: "INR", isoCode: "in", nameKR: "인도 루피", nameEN: "Indian Rupee", flag: "🇮🇳", isZeroDecimal: false, flagStyle: .fillCenter),
        CurrencyInfo(code: "MXN", isoCode: "mx", nameKR: "멕시코 페소", nameEN: "Mexican Peso", flag: "🇲🇽", isZeroDecimal: false, flagStyle: .fillCenter),
        CurrencyInfo(code: "BRL", isoCode: "br", nameKR: "브라질 헤알", nameEN: "Brazilian Real", flag: "🇧🇷", isZeroDecimal: false, flagStyle: .fillCenter),
        CurrencyInfo(code: "TRY", isoCode: "tr", nameKR: "튀르키예 리라", nameEN: "Turkish Lira", flag: "🇹🇷", isZeroDecimal: false, flagStyle: .fillCenter),
        CurrencyInfo(code: "AED", isoCode: "ae", nameKR: "아랍에미리트 디르함", nameEN: "UAE Dirham", flag: "🇦🇪", isZeroDecimal: false, flagStyle: .fillLeading),
        CurrencyInfo(code: "SAR", isoCode: "sa", nameKR: "사우디 리얄", nameEN: "Saudi Riyal", flag: "🇸🇦", isZeroDecimal: false, flagStyle: .fillCenter),
        CurrencyInfo(code: "SEK", isoCode: "se", nameKR: "스웨덴 크로나", nameEN: "Swedish Krona", flag: "🇸🇪", isZeroDecimal: false, flagStyle: .fillCenter),
        CurrencyInfo(code: "NOK", isoCode: "no", nameKR: "노르웨이 크로네", nameEN: "Norwegian Krone", flag: "🇳🇴", isZeroDecimal: false, flagStyle: .fillCenter),
        CurrencyInfo(code: "DKK", isoCode: "dk", nameKR: "덴마크 크로네", nameEN: "Danish Krone", flag: "🇩🇰", isZeroDecimal: false, flagStyle: .fillCenter),
        CurrencyInfo(code: "PLN", isoCode: "pl", nameKR: "폴란드 즈워티", nameEN: "Polish Zloty", flag: "🇵🇱", isZeroDecimal: false, flagStyle: .fillCenter),
        CurrencyInfo(code: "CZK", isoCode: "cz", nameKR: "체코 코루나", nameEN: "Czech Koruna", flag: "🇨🇿", isZeroDecimal: false, flagStyle: .fillLeading),
        CurrencyInfo(code: "HUF", isoCode: "hu", nameKR: "헝가리 포린트", nameEN: "Hungarian Forint", flag: "🇭🇺", isZeroDecimal: true, flagStyle: .fillCenter),
        CurrencyInfo(code: "ZAR", isoCode: "za", nameKR: "남아프리카 랜드", nameEN: "South African Rand", flag: "🇿🇦", isZeroDecimal: false, flagStyle: .fillLeading),
        CurrencyInfo(code: "EGP", isoCode: "eg", nameKR: "이집트 파운드", nameEN: "Egyptian Pound", flag: "🇪🇬", isZeroDecimal: false, flagStyle: .fillCenter),
        CurrencyInfo(code: "KZT", isoCode: "kz", nameKR: "카자흐스탄 텡게", nameEN: "Kazakhstani Tenge", flag: "🇰🇿", isZeroDecimal: false, flagStyle: .fillCenter),
        CurrencyInfo(code: "MNT", isoCode: "mn", nameKR: "몽골 투그릭", nameEN: "Mongolian Tugrik", flag: "🇲🇳", isZeroDecimal: true, flagStyle: .fillLeading),
        CurrencyInfo(code: "KHR", isoCode: "kh", nameKR: "캄보디아 리엘", nameEN: "Cambodian Riel", flag: "🇰🇭", isZeroDecimal: true, flagStyle: .fillCenter),
        CurrencyInfo(code: "NPR", isoCode: "np", nameKR: "네팔 루피", nameEN: "Nepalese Rupee", flag: "🇳🇵", isZeroDecimal: false, flagStyle: .fitOnColor(Color(white: 0.16))),
        CurrencyInfo(code: "ILS", isoCode: "il", nameKR: "이스라엘 셰켈", nameEN: "Israeli Shekel", flag: "🇮🇱", isZeroDecimal: false, flagStyle: .fitOnColor(.white)),
        CurrencyInfo(code: "MOP", isoCode: "mo", nameKR: "마카오 파타카", nameEN: "Macanese Pataca", flag: "🇲🇴", isZeroDecimal: false, flagStyle: .fitOnColor(Color(red: 0.0, green: 0.47, blue: 0.37))),
        CurrencyInfo(code: "KWD", isoCode: "kw", nameKR: "쿠웨이트 디나르", nameEN: "Kuwaiti Dinar", flag: "🇰🇼", isZeroDecimal: false, flagStyle: .fillLeading),
        CurrencyInfo(code: "BHD", isoCode: "bh", nameKR: "바레인 디나르", nameEN: "Bahraini Dinar", flag: "🇧🇭", isZeroDecimal: false, flagStyle: .fillCenter),
        CurrencyInfo(code: "BND", isoCode: "bn", nameKR: "브루나이 달러", nameEN: "Brunei Dollar", flag: "🇧🇳", isZeroDecimal: false, flagStyle: .fillCenter)
    ]

    static func info(for code: String) -> CurrencyInfo {
        all.first { $0.code == code }
            ?? CurrencyInfo(code: code, isoCode: "", nameKR: code, nameEN: code, flag: "🏳️", isZeroDecimal: false, flagStyle: .fillCenter)
    }

    static let fallbackRatesUSD: [String: Double] = [
        "USD": 1.0, "KRW": 1380.0, "CNY": 7.2, "EUR": 0.92, "JPY": 152.0,
        "VND": 25400.0, "THB": 34.5, "RUB": 92.0, "PHP": 58.0, "HKD": 7.78,
        "UZS": 12700.0, "TWD": 32.0, "GBP": 0.78, "CAD": 1.38, "AUD": 1.52,
        "CHF": 0.88, "SGD": 1.33, "MYR": 4.4, "IDR": 15800.0, "NZD": 1.66,
        "INR": 84.0, "MXN": 19.5, "BRL": 5.6, "TRY": 34.0, "AED": 3.67,
        "SAR": 3.75, "SEK": 10.6, "NOK": 10.9, "DKK": 6.85, "PLN": 4.0,
        "CZK": 23.2, "HUF": 370.0, "ZAR": 18.0, "EGP": 48.5, "KZT": 485.0,
        "MNT": 3400.0, "KHR": 4060.0, "NPR": 134.0, "ILS": 3.7, "MOP": 8.01,
        "KWD": 0.31, "BHD": 0.376, "BND": 1.33
    ]
}

// MARK: - Flag Disk & Memory Image Cache
@MainActor
final class FlagImageCache {
    static let shared = FlagImageCache()

    private let memCache = NSCache<NSString, UIImage>()
    private let cacheDir: URL

    private init() {
        let base = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask).first!
        self.cacheDir = base.appendingPathComponent("FlagPNGCache", isDirectory: true)
        try? FileManager.default.createDirectory(at: cacheDir, withIntermediateDirectories: true)
    }

    func cachedImage(isoCode: String) -> UIImage? {
        guard !isoCode.isEmpty else { return nil }
        let key = isoCode as NSString
        if let mem = memCache.object(forKey: key) {
            return mem
        }
        let fileURL = cacheDir.appendingPathComponent("\(isoCode).png")
        if let data = try? Data(contentsOf: fileURL), let img = UIImage(data: data) {
            memCache.setObject(img, forKey: key)
            return img
        }
        return nil
    }

    func loadImage(isoCode: String) async -> UIImage? {
        guard !isoCode.isEmpty else { return nil }
        if let cached = cachedImage(isoCode: isoCode) {
            return cached
        }
        guard let url = URL(string: "https://flagcdn.com/w160/\(isoCode.lowercased()).png") else {
            return nil
        }
        do {
            let (data, response) = try await URLSession.shared.data(from: url)
            guard (response as? HTTPURLResponse)?.statusCode == 200,
                  let img = UIImage(data: data) else {
                return nil
            }
            memCache.setObject(img, forKey: isoCode as NSString)
            let fileURL = cacheDir.appendingPathComponent("\(isoCode).png")
            try? data.write(to: fileURL, options: .atomic)
            return img
        } catch {
            return nil
        }
    }
}

// MARK: - Rate Source & Cache Models
enum RateSource: String, Codable {
    case yahoo
    case exim
    case fallback

    var shortLabel: String {
        switch self {
        case .yahoo: return "Yahoo"
        case .exim: return "수출입은행"
        case .fallback: return "기본값"
        }
    }
}

struct CachedPairRate: Codable {
    let rate: Double
    let updatedAt: Date
    let source: RateSource
    let eximDateLabel: String?
}

struct EximTableCache: Codable {
    let krwPerUnit: [String: Double]
    let searchDateYYYYMMDD: String
    let displayDate: String
    let fetchedAt: Date
}

// MARK: - Calculation History Model
struct CalcHistoryItem: Identifiable, Codable, Equatable {
    let id: UUID
    let timestamp: Date
    let topCurrencyCode: String
    let bottomCurrencyCode: String
    let inputExpression: String
    let rawResultValue: String
    let formattedTopResult: String
    let formattedBottomResult: String
    let usedCustomRate: Bool
}

// MARK: - Calculator Engine Types
enum MathOp: String, Equatable {
    case add = "+"
    case subtract = "−"
    case multiply = "×"
    case divide = "÷"
}

enum CalcToken: Equatable {
    case number(String)
    case op(MathOp)
}

enum DecimalMode: Int, CaseIterable, Identifiable {
    case auto = -1
    case zero = 0
    case two = 2
    case four = 4

    var id: Int { rawValue }
    var title: String {
        switch self {
        case .auto: return "자동"
        case .zero: return "정수"
        case .two: return "소수 2자리"
        case .four: return "소수 4자리"
        }
    }
}

// MARK: - API Response Decodables
private struct YahooChartResponse: Decodable {
    let chart: YahooChartBody?
}

private struct YahooChartBody: Decodable {
    let result: [YahooChartResult]?
}

private struct YahooChartResult: Decodable {
    let meta: YahooChartMeta?
}

private struct YahooChartMeta: Decodable {
    let regularMarketPrice: Double?
    let previousClose: Double?
    let chartPreviousClose: Double?
}

private struct EximRateItem: Decodable {
    let result: Int?
    let cur_unit: String?
    let deal_bas_r: String?
    let cur_nm: String?
}

private enum EximFetchOutcome {
    case success(EximTableCache)
    case missingKey
    case authError
    case quotaExceeded
    case failed
}

// MARK: - ViewModel
@MainActor
final class CurrencyViewModel: ObservableObject {
    private enum Keys {
        static let topCurrency = "cc_top_currency"
        static let bottomCurrency = "cc_bottom_currency"
        static let pairCache = "cc_pair_cache_v2"
        static let eximCache = "cc_exim_cache_v1"
        static let eximAuthKey = "cc_exim_auth_key"
        static let customRates = "cc_custom_rates"
        static let decimalMode = "cc_decimal_mode"
        static let hapticEnabled = "cc_haptic_enabled"
        static let calcHistory = "cc_calc_history"
    }

    private let historyRetentionSeconds: TimeInterval = 60 * 60 * 24 // 24시간 유지
    private let maxHistoryCount = 30
    private let weakCurrencies: Set<String> = ["KRW", "JPY", "VND", "IDR", "UZS", "KHR", "MNT", "HUF"]

    @Published var topCurrencyCode: String {
        didSet { UserDefaults.standard.set(topCurrencyCode, forKey: Keys.topCurrency) }
    }
    @Published var bottomCurrencyCode: String {
        didSet { UserDefaults.standard.set(bottomCurrencyCode, forKey: Keys.bottomCurrency) }
    }

    @Published var tokens: [CalcToken] = [.number("0")]
    @Published var justEvaluated: Bool = false

    @Published var pairCache: [String: CachedPairRate] = [:]
    @Published var eximCache: EximTableCache?
    @Published var eximAuthKey: String {
        didSet { UserDefaults.standard.set(eximAuthKey, forKey: Keys.eximAuthKey) }
    }

    @Published var isOffline: Bool = false
    @Published var isLoading: Bool = false

    @Published var customRates: [String: Double] = [:] {
        didSet { saveCustomRates() }
    }

    @Published var history: [CalcHistoryItem] = []

    @Published var decimalMode: DecimalMode {
        didSet { UserDefaults.standard.set(decimalMode.rawValue, forKey: Keys.decimalMode) }
    }
    @Published var hapticEnabled: Bool {
        didSet { UserDefaults.standard.set(hapticEnabled, forKey: Keys.hapticEnabled) }
    }

    @Published var toastMessage: String?
    private var toastTask: Task<Void, Never>?
    private var fetchTask: Task<Void, Never>?
    private var hasUserEdited: Bool = false

    init() {
        let ud = UserDefaults.standard
        self.topCurrencyCode = ud.string(forKey: Keys.topCurrency) ?? "USD"
        self.bottomCurrencyCode = ud.string(forKey: Keys.bottomCurrency) ?? "KRW"
        self.decimalMode = DecimalMode(rawValue: ud.object(forKey: Keys.decimalMode) as? Int ?? -1) ?? .auto
        self.hapticEnabled = ud.object(forKey: Keys.hapticEnabled) as? Bool ?? true
        self.eximAuthKey = ud.string(forKey: Keys.eximAuthKey) ?? defaultEximAuthKey

        if let data = ud.data(forKey: Keys.pairCache),
           let decoded = try? JSONDecoder().decode([String: CachedPairRate].self, from: data) {
            self.pairCache = decoded
        }

        if let eximData = ud.data(forKey: Keys.eximCache),
           let decodedExim = try? JSONDecoder().decode(EximTableCache.self, from: eximData) {
            self.eximCache = decodedExim
        }

        if let customData = ud.data(forKey: Keys.customRates),
           let decodedCustom = try? JSONDecoder().decode([String: Double].self, from: customData) {
            self.customRates = decodedCustom
        }

        if let historyData = ud.data(forKey: Keys.calcHistory),
           let decodedHistory = try? JSONDecoder().decode([CalcHistoryItem].self, from: historyData) {
            self.history = decodedHistory
            pruneExpiredHistory()
        }
    }

    // MARK: - Derived Currency Data
    var topCurrency: CurrencyInfo { CurrencyCatalog.info(for: topCurrencyCode) }
    var bottomCurrency: CurrencyInfo { CurrencyCatalog.info(for: bottomCurrencyCode) }

    var marketRateInfo: CachedPairRate {
        if topCurrencyCode == bottomCurrencyCode {
            return CachedPairRate(rate: 1.0, updatedAt: Date(), source: .yahoo, eximDateLabel: nil)
        }
        let directKey = "\(topCurrencyCode)_\(bottomCurrencyCode)"
        if let cached = pairCache[directKey], cached.rate > 0 {
            return cached
        }
        let inverseKey = "\(bottomCurrencyCode)_\(topCurrencyCode)"
        if let inv = pairCache[inverseKey], inv.rate > 0 {
            return CachedPairRate(
                rate: 1.0 / inv.rate,
                updatedAt: inv.updatedAt,
                source: inv.source,
                eximDateLabel: inv.eximDateLabel
            )
        }
        if let exim = eximCache,
           let topKRW = exim.krwPerUnit[topCurrencyCode],
           let botKRW = exim.krwPerUnit[bottomCurrencyCode],
           botKRW > 0 {
            return CachedPairRate(
                rate: topKRW / botKRW,
                updatedAt: exim.fetchedAt,
                source: .exim,
                eximDateLabel: exim.displayDate
            )
        }
        let topR = CurrencyCatalog.fallbackRatesUSD[topCurrencyCode] ?? 1.0
        let botR = CurrencyCatalog.fallbackRatesUSD[bottomCurrencyCode] ?? 1.0
        return CachedPairRate(
            rate: topR > 0 ? botR / topR : 1.0,
            updatedAt: Date.distantPast,
            source: .fallback,
            eximDateLabel: nil
        )
    }

    var activeRateInfo: (rate: Double, isCustom: Bool, market: CachedPairRate) {
        let market = marketRateInfo
        if topCurrencyCode == bottomCurrencyCode {
            return (1.0, false, market)
        }
        let directKey = "\(topCurrencyCode)_\(bottomCurrencyCode)"
        if let custom = customRates[directKey], custom > 0 {
            return (custom, true, market)
        }
        let inverseKey = "\(bottomCurrencyCode)_\(topCurrencyCode)"
        if let inverse = customRates[inverseKey], inverse > 0 {
            return (1.0 / inverse, true, market)
        }
        return (market.rate, false, market)
    }

    var evaluatedTopValue: Double {
        evaluate(tokens: tokens)
    }

    var convertedBottomValue: Double {
        evaluatedTopValue * activeRateInfo.rate
    }

    // MARK: - Formatting
    var formattedTopDisplay: String {
        tokens.map { token in
            switch token {
            case .op(let op): return op.rawValue
            case .number(let raw): return formatRawNumberString(raw)
            }
        }.joined()
    }

    var formattedBottomDisplay: String {
        let value = convertedBottomValue
        guard value.isFinite else { return "0" }
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = ","
        formatter.usesGroupingSeparator = true

        switch decimalMode {
        case .auto:
            if bottomCurrency.isZeroDecimal && abs(value) >= 1 {
                formatter.maximumFractionDigits = 0
                formatter.minimumFractionDigits = 0
            } else if abs(value) > 0 && abs(value) < 0.01 {
                formatter.maximumFractionDigits = 4
                formatter.minimumFractionDigits = 0
            } else {
                formatter.maximumFractionDigits = 2
                formatter.minimumFractionDigits = 0
            }
        case .zero: formatter.maximumFractionDigits = 0
        case .two:  formatter.maximumFractionDigits = 2
        case .four: formatter.maximumFractionDigits = 4
        }
        return formatter.string(from: NSNumber(value: value)) ?? "0"
    }

    var formattedUnitRateLine: String {
        "1 \(topCurrencyCode) = \(formatRateValue(activeRateInfo.rate)) \(bottomCurrencyCode)"
    }

    func formatRateValue(_ rate: Double) -> String {
        guard rate.isFinite else { return "0" }
        let f = NumberFormatter()
        f.numberStyle = .decimal
        f.usesGroupingSeparator = true
        if rate >= 100 {
            f.maximumFractionDigits = 2
        } else if rate >= 1 {
            f.maximumFractionDigits = 4
        } else {
            f.maximumFractionDigits = 6
        }
        f.minimumFractionDigits = 0
        return f.string(from: NSNumber(value: rate)) ?? "\(rate)"
    }

    func relativeStatusText(now: Date) -> String {
        if isLoading {
            return "환율 불러오는 중..."
        }
        let info = activeRateInfo
        if info.isCustom {
            return "자체 환율 적용 중"
        }
        let market = info.market
        if market.source == .fallback {
            return isOffline ? "오프라인 · 기본 환율" : "업데이트 대기"
        }

        let diff = max(0, Int(now.timeIntervalSince(market.updatedAt)))
        let timeStr: String
        if diff < 60 {
            timeStr = "방금"
        } else if diff < 3600 {
            timeStr = "\(diff / 60)분 전"
        } else if diff < 86400 {
            timeStr = "\(diff / 3600)시간 전"
        } else {
            timeStr = "\(diff / 86400)일 전"
        }

        let sourceTag: String
        if market.source == .exim, let d = market.eximDateLabel {
            sourceTag = "수출입은행(\(d))"
        } else {
            sourceTag = market.source.shortLabel
        }

        return isOffline ? "\(sourceTag) · \(timeStr) (오프라인)" : "\(sourceTag) · \(timeStr)"
    }

    // MARK: - On-Demand Fetching (Primary: Yahoo Finance Chart API, Fallback: Korea Eximbank)
    func triggerFetchForCurrentPair(force: Bool = false) {
        fetchTask?.cancel()
        fetchTask = Task { [weak self] in
            await self?.fetchCurrentPair(force: force)
        }
    }

    private func fetchCurrentPair(force: Bool) async {
        let top = topCurrencyCode
        let bottom = bottomCurrencyCode

        if top == bottom {
            isLoading = false
            isOffline = false
            return
        }

        isLoading = true
        defer { isLoading = false }

        // 1차 (메인): Yahoo Finance 비공식 Chart API (선택된 통화쌍만 조회)
        if let yahooRate = await fetchYahooRate(from: top, to: bottom) {
            guard !Task.isCancelled else { return }
            let entry = CachedPairRate(rate: yahooRate, updatedAt: Date(), source: .yahoo, eximDateLabel: nil)
            savePairCache(key: "\(top)_\(bottom)", entry: entry)
            isOffline = false
            if force {
                showToast("Yahoo 실시간 환율 업데이트 완료")
            }
            return
        }

        guard !Task.isCancelled else { return }

        // 2차 (서브): 한국수출입은행 Open API
        let eximOutcome = await fetchKoreaEximbankRates(forceNetwork: force)
        guard !Task.isCancelled else { return }

        switch eximOutcome {
        case .success(let table):
            eximCache = table
            saveEximCache(table)
            if let topKRW = table.krwPerUnit[top],
               let botKRW = table.krwPerUnit[bottom],
               botKRW > 0 {
                let rate = topKRW / botKRW
                let entry = CachedPairRate(
                    rate: rate,
                    updatedAt: Date(),
                    source: .exim,
                    eximDateLabel: table.displayDate
                )
                savePairCache(key: "\(top)_\(bottom)", entry: entry)
                isOffline = false
                if force {
                    showToast("수출입은행(\(table.displayDate)) 환율 적용")
                }
                return
            } else {
                isOffline = true
                if force {
                    showToast("야후 연결 실패 · 수출입은행 미지원 통화(캐시 유지)")
                }
                return
            }

        case .missingKey:
            isOffline = true
            if force {
                showToast("야후 연결 실패 · 최근 캐시 유지 (설정에서 수출입은행 키 등록 가능)")
            }

        case .authError:
            isOffline = true
            if force {
                showToast("수출입은행 인증키 오류 · 설정을 확인하세요")
            }

        case .quotaExceeded:
            isOffline = true
            if force {
                showToast("수출입은행 일일 호출 한도 초과 · 캐시 유지")
            }

        case .failed:
            isOffline = true
            if force {
                showToast("인터넷 연결 없음 · 최근 환율 유지")
            }
        }
    }

    // 설정 화면에서 한국수출입은행 API 키 연결 테스트용
    func testEximbankConnection() async -> String {
        let outcome = await fetchKoreaEximbankRates(forceNetwork: true)
        switch outcome {
        case .success(let table):
            eximCache = table
            saveEximCache(table)
            let usd = table.krwPerUnit["USD"].map { formatRateValue($0) } ?? "-"
            return "연결 성공! (\(table.displayDate) 고시 · 1 USD = \(usd) KRW)"
        case .missingKey:
            return "API 키가 비어 있습니다."
        case .authError:
            return "인증키 오류입니다. (result: 3)"
        case .quotaExceeded:
            return "일일 호출 제한(1,000회) 초과입니다. (result: 4)"
        case .failed:
            return "수출입은행 서버 연결에 실패했습니다."
        }
    }

    // MARK: - Yahoo Finance Chart API Helpers
    private func fetchYahooRate(from top: String, to bottom: String) async -> Double? {
        // 약세 통화 -> 강세 통화(예: KRW -> USD)는 역방향(USDKRW=X)의 역수로 구해야 소수점 정밀도 손실 없음
        if weakCurrencies.contains(top) && !weakCurrencies.contains(bottom) {
            if let inv = await fetchYahooChartPrice(symbol: "\(bottom)\(top)=X"), inv > 0 {
                return 1.0 / inv
            }
            if bottom == "USD", let invShort = await fetchYahooChartPrice(symbol: "\(top)=X"), invShort > 0 {
                return 1.0 / invShort
            }
            if let direct = await fetchYahooChartPrice(symbol: "\(top)\(bottom)=X"), direct > 0 {
                return direct
            }
        } else {
            if let direct = await fetchYahooChartPrice(symbol: "\(top)\(bottom)=X"), direct > 0 {
                return direct
            }
            if top == "USD", let short = await fetchYahooChartPrice(symbol: "\(bottom)=X"), short > 0 {
                return short
            }
            if let inv = await fetchYahooChartPrice(symbol: "\(bottom)\(top)=X"), inv > 0 {
                return 1.0 / inv
            }
        }

        // 직통 페어가 없는 희귀 통화쌍은 USD 경유 교차 환산
        if top != "USD" && bottom != "USD" {
            async let usdToTop = fetchYahooUSDTo(top)
            async let usdToBottom = fetchYahooUSDTo(bottom)
            if let rTop = await usdToTop, let rBottom = await usdToBottom, rTop > 0 {
                return rBottom / rTop
            }
        }
        return nil
    }

    private func fetchYahooUSDTo(_ currency: String) async -> Double? {
        if let p = await fetchYahooChartPrice(symbol: "USD\(currency)=X"), p > 0 {
            return p
        }
        if let p = await fetchYahooChartPrice(symbol: "\(currency)=X"), p > 0 {
            return p
        }
        if let inv = await fetchYahooChartPrice(symbol: "\(currency)USD=X"), inv > 0 {
            return 1.0 / inv
        }
        return nil
    }

    private func fetchYahooChartPrice(symbol: String) async -> Double? {
        let hosts = ["query1.finance.yahoo.com", "query2.finance.yahoo.com"]
        let encoded = symbol.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? symbol

        for host in hosts {
            guard !Task.isCancelled else { return nil }
            guard let url = URL(string: "https://\(host)/v8/finance/chart/\(encoded)?range=1d&interval=1d") else {
                continue
            }
            var req = URLRequest(url: url, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: 6)
            req.httpMethod = "GET"
            req.setValue(
                "Mozilla/5.0 (iPhone; CPU iPhone OS 18_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.0 Mobile/15E148 Safari/604.1",
                forHTTPHeaderField: "User-Agent"
            )
            req.setValue("application/json", forHTTPHeaderField: "Accept")

            do {
                let (data, response) = try await URLSession.shared.data(for: req)
                guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
                    continue
                }
                let decoded = try JSONDecoder().decode(YahooChartResponse.self, from: data)
                if let meta = decoded.chart?.result?.first?.meta {
                    if let live = meta.regularMarketPrice, live > 0 { return live }
                    if let prev = meta.previousClose, prev > 0 { return prev }
                    if let chartPrev = meta.chartPreviousClose, chartPrev > 0 { return chartPrev }
                }
            } catch {
                continue
            }
        }
        return nil
    }

    // MARK: - Korea Eximbank Open API Helpers
    private func fetchKoreaEximbankRates(forceNetwork: Bool) async -> EximFetchOutcome {
        let key = eximAuthKey.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !key.isEmpty else { return .missingKey }

        var kstCalendar = Calendar(identifier: .gregorian)
        kstCalendar.timeZone = TimeZone(identifier: "Asia/Seoul")!

        let ymdFormatter = DateFormatter()
        ymdFormatter.calendar = kstCalendar
        ymdFormatter.timeZone = kstCalendar.timeZone
        ymdFormatter.dateFormat = "yyyyMMdd"

        let displayFormatter = DateFormatter()
        displayFormatter.calendar = kstCalendar
        displayFormatter.timeZone = kstCalendar.timeZone
        displayFormatter.dateFormat = "M/d"

        let now = Date()
        let todayYMD = ymdFormatter.string(from: now)

        // 오늘 이미 성공적으로 불러온 수출입은행 데이터가 있다면 일일 호출량 절약을 위해 재사용
        if !forceNetwork, let cached = eximCache, cached.searchDateYYYYMMDD == todayYMD {
            return .success(cached)
        }

        // 영업일 기준 최대 10영업일(달력 기준 최대 16일) 거슬러 올라가며 조회 (주말/공휴일/오전 11시 이전 빈 배열 대응)
        var attempts = 0
        for dayOffset in 0..<16 {
            guard !Task.isCancelled else { return .failed }
            guard let targetDate = kstCalendar.date(byAdding: .day, value: -dayOffset, to: now) else {
                continue
            }
            let weekday = kstCalendar.component(.weekday, from: targetDate)
            // 토요일(7), 일요일(1)은 고시 데이터가 없으므로 바로 건너뜀
            if weekday == 1 || weekday == 7 {
                continue
            }

            // 평일 오전 10시 50분 이전이면 당일 조회 생략 후 직전 영업일부터 조회 (불필요한 호출 절약)
            if dayOffset == 0 {
                let hour = kstCalendar.component(.hour, from: now)
                let minute = kstCalendar.component(.minute, from: now)
                if hour < 10 || (hour == 10 && minute < 50) {
                    continue
                }
            }

            attempts += 1
            if attempts > 10 { break }

            let searchDate = ymdFormatter.string(from: targetDate)
            var components = URLComponents(string: "https://oapi.koreaexim.go.kr/site/program/financial/exchangeJSON")
            components?.queryItems = [
                URLQueryItem(name: "authkey", value: key),
                URLQueryItem(name: "searchdate", value: searchDate),
                URLQueryItem(name: "data", value: "AP01")
            ]
            guard let url = components?.url else { continue }

            var req = URLRequest(url: url, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: 8)
            req.httpMethod = "GET"

            do {
                let (data, response) = try await URLSession.shared.data(for: req)
                guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
                    continue
                }

                // 빈 응답 또는 "null" 처리
                let trimmedBody = String(data: data, encoding: .utf8)?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
                if trimmedBody.isEmpty || trimmedBody == "null" || trimmedBody == "[]" {
                    continue
                }

                // 배열 디코딩 시도 (단일 에러 객체 대응 포함)
                var items: [EximRateItem] = []
                if let decodedArray = try? JSONDecoder().decode([EximRateItem].self, from: data) {
                    items = decodedArray
                } else if let singleErr = try? JSONDecoder().decode(EximRateItem.self, from: data) {
                    items = [singleErr]
                }

                guard let first = items.first else { continue }
                if let resultCode = first.result, resultCode != 1 {
                    if resultCode == 3 { return .authError }
                    if resultCode == 4 { return .quotaExceeded }
                    return .failed
                }

                let parsedTable = parseEximItems(items)
                if !parsedTable.isEmpty {
                    let cache = EximTableCache(
                        krwPerUnit: parsedTable,
                        searchDateYYYYMMDD: searchDate,
                        displayDate: displayFormatter.string(from: targetDate),
                        fetchedAt: Date()
                    )
                    return .success(cache)
                }
            } catch {
                // 네트워크 자체가 끊긴 경우 루프 중단
                return .failed
            }
        }

        return .failed
    }

    private func parseEximItems(_ items: [EximRateItem]) -> [String: Double] {
        var krwTable: [String: Double] = ["KRW": 1.0]

        for item in items {
            guard let rawUnit = item.cur_unit?.trimmingCharacters(in: .whitespacesAndNewlines),
                  let rawRate = item.deal_bas_r?.replacingOccurrences(of: ",", with: "").trimmingCharacters(in: .whitespacesAndNewlines),
                  let rateValue = Double(rawRate),
                  rateValue > 0 else {
                continue
            }

            // 예: "JPY(100)" -> code = "JPY", divisor = 100.0
            // 예: "IDR(100)" -> code = "IDR", divisor = 100.0
            let code: String
            let divisor: Double
            if let openParen = rawUnit.firstIndex(of: "("),
               let closeParen = rawUnit.firstIndex(of: ")"),
               openParen < closeParen {
                code = String(rawUnit[..<openParen]).uppercased()
                let numStr = String(rawUnit[rawUnit.index(after: openParen)..<closeParen])
                divisor = Double(numStr) ?? 1.0
            } else {
                code = rawUnit.uppercased()
                divisor = 1.0
            }

            let perSingleUnit = divisor > 0 ? (rateValue / divisor) : rateValue
            krwTable[code] = perSingleUnit

            // 한국수출입은행은 위안화를 "CNH"로 내려주므로 "CNY"에도 동일 매핑
            if code == "CNH" {
                krwTable["CNY"] = perSingleUnit
            }
        }

        return krwTable
    }

    private func savePairCache(key: String, entry: CachedPairRate) {
        pairCache[key] = entry
        if let encoded = try? JSONEncoder().encode(pairCache) {
            UserDefaults.standard.set(encoded, forKey: Keys.pairCache)
        }
    }

    private func saveEximCache(_ cache: EximTableCache) {
        if let encoded = try? JSONEncoder().encode(cache) {
            UserDefaults.standard.set(encoded, forKey: Keys.eximCache)
        }
    }

    private func saveCustomRates() {
        if let data = try? JSONEncoder().encode(customRates) {
            UserDefaults.standard.set(data, forKey: Keys.customRates)
        }
    }

    // MARK: - History Management
    func recordCurrentToHistory(explicitExpression: String? = nil, forceRecord: Bool = false) {
        guard forceRecord || hasUserEdited else { return }
        let topVal = evaluatedTopValue
        guard topVal != 0, topVal.isFinite else { return }

        let expr = explicitExpression ?? formattedTopDisplay
        let rawStr = cleanDoubleToRawString(topVal)
        let topFormatted = formatRawNumberString(rawStr)
        let bottomFormatted = formattedBottomDisplay

        if let latest = history.first,
           latest.topCurrencyCode == topCurrencyCode,
           latest.bottomCurrencyCode == bottomCurrencyCode,
           latest.inputExpression == expr,
           latest.formattedBottomResult == bottomFormatted {
            return
        }

        let item = CalcHistoryItem(
            id: UUID(),
            timestamp: Date(),
            topCurrencyCode: topCurrencyCode,
            bottomCurrencyCode: bottomCurrencyCode,
            inputExpression: expr,
            rawResultValue: rawStr,
            formattedTopResult: topFormatted,
            formattedBottomResult: bottomFormatted,
            usedCustomRate: activeRateInfo.isCustom
        )

        history.insert(item, at: 0)
        pruneExpiredHistory()
        saveHistory()
    }

    func restoreHistory(_ item: CalcHistoryItem) {
        triggerHaptic(.light)
        let pairChanged = (topCurrencyCode != item.topCurrencyCode || bottomCurrencyCode != item.bottomCurrencyCode)
        topCurrencyCode = item.topCurrencyCode
        bottomCurrencyCode = item.bottomCurrencyCode
        tokens = [.number(item.rawResultValue)]
        justEvaluated = false
        hasUserEdited = false
        showToast("계산 내역을 불러왔습니다")
        if pairChanged {
            triggerFetchForCurrentPair()
        }
    }

    func deleteHistory(id: UUID) {
        history.removeAll { $0.id == id }
        saveHistory()
    }

    func clearHistory() {
        history.removeAll()
        saveHistory()
        showToast("계산 내역을 비웠습니다")
    }

    func pruneExpiredHistory() {
        let now = Date()
        let valid = history.filter { now.timeIntervalSince($0.timestamp) < historyRetentionSeconds }
        let trimmed = Array(valid.prefix(maxHistoryCount))
        if trimmed != history {
            history = trimmed
            saveHistory()
        }
    }

    private func saveHistory() {
        if let data = try? JSONEncoder().encode(history) {
            UserDefaults.standard.set(data, forKey: Keys.calcHistory)
        }
    }

    // MARK: - Keypad Actions
    func triggerHaptic(_ style: UIImpactFeedbackGenerator.FeedbackStyle = .light) {
        guard hapticEnabled else { return }
        let gen = UIImpactFeedbackGenerator(style: style)
        gen.impactOccurred()
    }

    func inputDigit(_ digit: String) {
        triggerHaptic()
        hasUserEdited = true
        if justEvaluated {
            tokens = [.number(digit)]
            justEvaluated = false
            return
        }
        guard let last = tokens.last else {
            tokens = [.number(digit)]
            return
        }
        switch last {
        case .number(let str):
            let digitCount = str.filter(\.isNumber).count
            guard digitCount < 13 else { return }
            if str == "0" {
                tokens[tokens.count - 1] = .number(digit)
            } else if str == "-0" {
                tokens[tokens.count - 1] = .number("-" + digit)
            } else {
                tokens[tokens.count - 1] = .number(str + digit)
            }
        case .op:
            tokens.append(.number(digit))
        }
    }

    func inputDecimal() {
        triggerHaptic()
        hasUserEdited = true
        if justEvaluated {
            tokens = [.number("0.")]
            justEvaluated = false
            return
        }
        guard let last = tokens.last else {
            tokens = [.number("0.")]
            return
        }
        switch last {
        case .number(let str):
            if !str.contains(".") {
                tokens[tokens.count - 1] = .number(str + ".")
            }
        case .op:
            tokens.append(.number("0."))
        }
    }

    func inputOperator(_ op: MathOp) {
        triggerHaptic()
        hasUserEdited = true
        justEvaluated = false
        guard let last = tokens.last else { return }
        switch last {
        case .op:
            tokens[tokens.count - 1] = .op(op)
        case .number(let str):
            if str.hasSuffix(".") {
                tokens[tokens.count - 1] = .number(String(str.dropLast()))
            }
            tokens.append(.op(op))
        }
    }

    func toggleSign() {
        triggerHaptic()
        hasUserEdited = true
        justEvaluated = false
        guard let last = tokens.last, case .number(let str) = last else { return }
        if str == "0" || str == "0." { return }
        if str.hasPrefix("-") {
            tokens[tokens.count - 1] = .number(String(str.dropFirst()))
        } else {
            tokens[tokens.count - 1] = .number("-" + str)
        }
    }

    func backspace() {
        triggerHaptic()
        justEvaluated = false
        guard let last = tokens.last else {
            tokens = [.number("0")]
            return
        }
        switch last {
        case .op:
            tokens.removeLast()
        case .number(let str):
            let dropped = String(str.dropLast())
            if dropped.isEmpty || dropped == "-" {
                if tokens.count == 1 {
                    tokens = [.number("0")]
                } else {
                    tokens.removeLast()
                }
            } else {
                tokens[tokens.count - 1] = .number(dropped)
            }
        }
    }

    func clearAll() {
        triggerHaptic(.medium)
        recordCurrentToHistory()
        tokens = [.number("0")]
        justEvaluated = false
        hasUserEdited = false
    }

    func evaluateEquals() {
        triggerHaptic(.medium)
        let exprBefore = formattedTopDisplay
        let result = evaluate(tokens: tokens)
        guard result.isFinite else {
            tokens = [.number("0")]
            justEvaluated = true
            return
        }
        tokens = [.number(cleanDoubleToRawString(result))]
        justEvaluated = true
        hasUserEdited = true
        recordCurrentToHistory(explicitExpression: exprBefore, forceRecord: true)
    }

    func swapCurrencies() {
        triggerHaptic(.medium)
        recordCurrentToHistory()
        let oldTop = topCurrencyCode
        topCurrencyCode = bottomCurrencyCode
        bottomCurrencyCode = oldTop
        // 역방향 환율은 캐시에서 즉시 계산되며, 백그라운드로 최신 환율도 재확인
        triggerFetchForCurrentPair()
    }

    func selectCurrency(isTop: Bool, code: String) {
        let changed = isTop ? (topCurrencyCode != code) : (bottomCurrencyCode != code)
        recordCurrentToHistory()
        if isTop {
            topCurrencyCode = code
        } else {
            bottomCurrencyCode = code
        }
        if changed {
            triggerFetchForCurrentPair()
        }
    }

    // MARK: - Clipboard & Custom Rate
    func copyConvertedAmount() {
        recordCurrentToHistory()
        UIPasteboard.general.string = formattedBottomDisplay
        showToast("복사됨: \(formattedBottomDisplay) \(bottomCurrencyCode)")
    }

    func pasteToTopAmount() {
        guard let raw = UIPasteboard.general.string else {
            showToast("클립보드가 비어 있습니다")
            return
        }
        let cleaned = extractCleanNumber(from: raw)
        guard !cleaned.isEmpty else {
            showToast("붙여넣을 숫자를 찾지 못했습니다")
            return
        }
        tokens = [.number(cleaned)]
        justEvaluated = false
        hasUserEdited = true
        showToast("붙여넣기 완료")
    }

    func setCustomRate(_ rate: Double) {
        guard rate > 0, topCurrencyCode != bottomCurrencyCode else { return }
        let directKey = "\(topCurrencyCode)_\(bottomCurrencyCode)"
        let inverseKey = "\(bottomCurrencyCode)_\(topCurrencyCode)"
        customRates.removeValue(forKey: inverseKey)
        customRates[directKey] = rate
        showToast("자체 환율이 적용되었습니다")
    }

    func removeCustomRateForCurrentPair() {
        let directKey = "\(topCurrencyCode)_\(bottomCurrencyCode)"
        let inverseKey = "\(bottomCurrencyCode)_\(topCurrencyCode)"
        customRates.removeValue(forKey: directKey)
        customRates.removeValue(forKey: inverseKey)
        showToast("시장 환율로 되돌렸습니다")
    }

    func removeCustomRate(key: String) {
        customRates.removeValue(forKey: key)
    }

    func showToast(_ message: String) {
        toastTask?.cancel()
        withAnimation(.spring(duration: 0.25)) {
            toastMessage = message
        }
        toastTask = Task {
            try? await Task.sleep(for: .seconds(2.0))
            if !Task.isCancelled {
                withAnimation(.easeOut(duration: 0.25)) {
                    toastMessage = nil
                }
            }
        }
    }

    // MARK: - Pure Swift PEMDAS Evaluator
    private func evaluate(tokens: [CalcToken]) -> Double {
        var values: [Double] = []
        var ops: [MathOp] = []

        for token in tokens {
            switch token {
            case .number(let str): values.append(Double(str) ?? 0)
            case .op(let op):      ops.append(op)
            }
        }

        while ops.count >= values.count && !ops.isEmpty {
            ops.removeLast()
        }
        guard !values.isEmpty else { return 0 }

        var reducedValues: [Double] = [values[0]]
        var reducedOps: [MathOp] = []

        for i in 0..<ops.count {
            let op = ops[i]
            let nextVal = values[i + 1]
            switch op {
            case .multiply:
                reducedValues[reducedValues.count - 1] *= nextVal
            case .divide:
                reducedValues[reducedValues.count - 1] = nextVal == 0 ? 0 : (reducedValues[reducedValues.count - 1] / nextVal)
            case .add, .subtract:
                reducedOps.append(op)
                reducedValues.append(nextVal)
            }
        }

        var result = reducedValues[0]
        for i in 0..<reducedOps.count {
            switch reducedOps[i] {
            case .add:      result += reducedValues[i + 1]
            case .subtract: result -= reducedValues[i + 1]
            default: break
            }
        }
        return result
    }

    private func formatRawNumberString(_ raw: String) -> String {
        let isNegative = raw.hasPrefix("-")
        let unsigned = isNegative ? String(raw.dropFirst()) : raw
        let parts = unsigned.split(separator: ".", omittingEmptySubsequences: false)
        let intPartStr = String(parts[0])

        let formattedInt: String
        if let intVal = Decimal(string: intPartStr) {
            let f = NumberFormatter()
            f.numberStyle = .decimal
            f.groupingSeparator = ","
            formattedInt = f.string(from: intVal as NSDecimalNumber) ?? intPartStr
        } else {
            formattedInt = intPartStr
        }

        let prefix = isNegative ? "-" : ""
        if parts.count > 1 {
            return "\(prefix)\(formattedInt).\(parts[1])"
        }
        return "\(prefix)\(formattedInt)"
    }

    private func cleanDoubleToRawString(_ value: Double) -> String {
        if abs(value) < 1e-10 { return "0" }
        let rounded = (value * 1_000_000).rounded() / 1_000_000
        if rounded.truncatingRemainder(dividingBy: 1) == 0 && abs(rounded) < 1e13 {
            return String(format: "%.0f", rounded)
        }
        var str = String(format: "%.6f", rounded)
        while str.hasSuffix("0") { str.removeLast() }
        if str.hasSuffix(".") { str.removeLast() }
        return str
    }

    private func extractCleanNumber(from text: String) -> String {
        var result = ""
        var hasDot = false
        for char in text.trimmingCharacters(in: .whitespacesAndNewlines) {
            if char == "-" && result.isEmpty {
                result.append(char)
            } else if char.isNumber {
                result.append(char)
            } else if char == "." && !hasDot {
                if result.isEmpty || result == "-" { result.append("0") }
                result.append(".")
                hasDot = true
            }
        }
        if result == "-" || result == "." { return "" }
        return result
    }
}

// MARK: - Main Screen
struct ContentView: View {
    @StateObject private var vm = CurrencyViewModel()
    @Environment(\.scenePhase) private var scenePhase

    private enum PickerTarget: Identifiable {
        case top, bottom
        var id: Int { self == .top ? 0 : 1 }
    }

    @State private var pickerTarget: PickerTarget?
    @State private var showHistorySheet = false
    @State private var showCustomRateSheet = false
    @State private var showSettingsSheet = false

    var body: some View {
        GeometryReader { geo in
            // 아이폰 기본 계산기와 동일한 여백·간격으로 버튼 크기 확대
            let horizontalPadding: CGFloat = 12
            let spacing: CGFloat = 10
            let maxWidthButton = (geo.size.width - horizontalPadding * 2 - spacing * 3) / 4
            let maxHeightButton = (geo.size.height * 0.64 - spacing * 4) / 5
            let buttonSize = max(58, min(maxWidthButton, maxHeightButton))

            ZStack(alignment: .top) {
                Color.black.ignoresSafeArea()

                VStack(spacing: 0) {
                    // 최상단 바: 새로고침 / 환율 상태 / 간단 설정창 메뉴
                    topStatusBar
                        .padding(.horizontal, 16)
                        .padding(.top, 4)

                    Spacer(minLength: 8)

                    // 통화 변환 표시 영역
                    VStack(spacing: 0) {
                        CurrencyRowView(
                            currency: vm.topCurrency,
                            amountText: vm.formattedTopDisplay,
                            isPrimaryInput: true
                        ) {
                            vm.triggerHaptic()
                            pickerTarget = .top
                        }

                        Divider()
                            .overlay(Color.white.opacity(0.14))
                            .padding(.horizontal, 18)

                        CurrencyRowView(
                            currency: vm.bottomCurrency,
                            amountText: vm.formattedBottomDisplay,
                            isPrimaryInput: false
                        ) {
                            vm.triggerHaptic()
                            pickerTarget = .bottom
                        }
                    }

                    Spacer(minLength: 10)

                    // 하단 원형 키패드 (아이폰 기본 계산기 크기·비율)
                    VStack(spacing: spacing) {
                        HStack(spacing: spacing) {
                            CalcButton(size: buttonSize, style: .utility, action: vm.backspace) {
                                Image(systemName: "delete.left")
                                    .font(.system(size: buttonSize * 0.35, weight: .regular))
                            }
                            CalcButton(size: buttonSize, style: .utility, action: vm.clearAll) {
                                Text("C")
                                    .font(.system(size: buttonSize * 0.41, weight: .regular))
                            }
                            CalcButton(size: buttonSize, style: .utility, action: vm.swapCurrencies) {
                                Image(systemName: "arrow.up.arrow.down")
                                    .font(.system(size: buttonSize * 0.35, weight: .medium))
                            }
                            CalcButton(size: buttonSize, style: .operation) {
                                vm.inputOperator(.divide)
                            } label: {
                                Image(systemName: "divide")
                                    .font(.system(size: buttonSize * 0.39, weight: .medium))
                            }
                        }

                        HStack(spacing: spacing) {
                            digitButton("7", size: buttonSize)
                            digitButton("8", size: buttonSize)
                            digitButton("9", size: buttonSize)
                            CalcButton(size: buttonSize, style: .operation) {
                                vm.inputOperator(.multiply)
                            } label: {
                                Image(systemName: "multiply")
                                    .font(.system(size: buttonSize * 0.39, weight: .medium))
                            }
                        }

                        HStack(spacing: spacing) {
                            digitButton("4", size: buttonSize)
                            digitButton("5", size: buttonSize)
                            digitButton("6", size: buttonSize)
                            CalcButton(size: buttonSize, style: .operation) {
                                vm.inputOperator(.subtract)
                            } label: {
                                Image(systemName: "minus")
                                    .font(.system(size: buttonSize * 0.39, weight: .medium))
                            }
                        }

                        HStack(spacing: spacing) {
                            digitButton("1", size: buttonSize)
                            digitButton("2", size: buttonSize)
                            digitButton("3", size: buttonSize)
                            CalcButton(size: buttonSize, style: .operation) {
                                vm.inputOperator(.add)
                            } label: {
                                Image(systemName: "plus")
                                    .font(.system(size: buttonSize * 0.39, weight: .medium))
                            }
                        }

                        HStack(spacing: spacing) {
                            CalcButton(size: buttonSize, style: .digit, action: vm.toggleSign) {
                                Image(systemName: "plus.forwardslash.minus")
                                    .font(.system(size: buttonSize * 0.35, weight: .regular))
                            }
                            digitButton("0", size: buttonSize)
                            CalcButton(size: buttonSize, style: .digit, action: vm.inputDecimal) {
                                Text(".")
                                    .font(.system(size: buttonSize * 0.45, weight: .regular))
                                    .offset(y: -buttonSize * 0.04)
                            }
                            CalcButton(size: buttonSize, style: .operation, action: vm.evaluateEquals) {
                                Image(systemName: "equal")
                                    .font(.system(size: buttonSize * 0.39, weight: .medium))
                            }
                        }
                    }
                    .padding(.horizontal, horizontalPadding)
                    .padding(.bottom, 6)
                }

                // 상단 토스트 알림
                if let toast = vm.toastMessage {
                    Text(toast)
                        .font(.system(size: 13, weight: .medium))
                        .foregroundStyle(.white)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(.ultraThinMaterial, in: Capsule())
                        .overlay(Capsule().stroke(Color.white.opacity(0.22), lineWidth: 0.8))
                        .padding(.horizontal, 24)
                        .padding(.top, 56)
                        .transition(.move(edge: .top).combined(with: .opacity))
                }
            }
        }
        .task {
            vm.triggerFetchForCurrentPair()
        }
        .onChange(of: scenePhase) { _, newPhase in
            if newPhase == .active {
                vm.pruneExpiredHistory()
                vm.triggerFetchForCurrentPair()
            } else if newPhase == .background {
                vm.recordCurrentToHistory()
            }
        }
        .sheet(item: $pickerTarget) { target in
            CurrencyPickerSheet(
                selectedCode: target == .top ? vm.topCurrencyCode : vm.bottomCurrencyCode
            ) { chosenCode in
                vm.selectCurrency(isTop: target == .top, code: chosenCode)
            }
        }
        .sheet(isPresented: $showHistorySheet) {
            HistorySheet(vm: vm)
        }
        .sheet(isPresented: $showCustomRateSheet) {
            CustomRateSheet(vm: vm)
        }
        .sheet(isPresented: $showSettingsSheet) {
            SettingsSheet(vm: vm)
        }
    }

    private func digitButton(_ title: String, size: CGFloat) -> some View {
        CalcButton(size: size, style: .digit) {
            vm.inputDigit(title)
        } label: {
            Text(title)
                .font(.system(size: size * 0.44, weight: .regular))
        }
    }

    private var topStatusBar: some View {
        HStack {
            // 좌측 상단: 환율 새로고침 버튼
            Button {
                vm.triggerHaptic()
                vm.triggerFetchForCurrentPair(force: true)
            } label: {
                Image(systemName: "arrow.clockwise")
                    .font(.system(size: 18, weight: .medium))
                    .foregroundStyle(.white)
                    .rotationEffect(.degrees(vm.isLoading ? 360 : 0))
                    .animation(
                        vm.isLoading
                        ? .linear(duration: 0.9).repeatForever(autoreverses: false)
                        : .default,
                        value: vm.isLoading
                    )
                    .frame(width: 44, height: 44)
                    .background(Color.white.opacity(0.12), in: Circle())
                    .overlay(Circle().stroke(Color.white.opacity(0.18), lineWidth: 0.8))
            }

            Spacer(minLength: 8)

            // 중앙: 기준 환율 및 API 출처 / 업데이트 시간
            TimelineView(.periodic(from: .now, by: 30)) { context in
                VStack(spacing: 3) {
                    Text(vm.formattedUnitRateLine)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(.white.opacity(0.92))
                        .lineLimit(1)
                        .minimumScaleFactor(0.75)

                    Text(vm.relativeStatusText(now: context.date))
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(
                            vm.activeRateInfo.isCustom
                            ? Color.orange
                            : (vm.isOffline ? Color.gray : Color(red: 0.22, green: 0.82, blue: 0.72))
                        )
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)
                }
            }

            Spacer(minLength: 8)

            // 우측 상단: 간단 설정창 메뉴 (계산 내역 포함)
            Menu {
                Button {
                    vm.recordCurrentToHistory()
                    showHistorySheet = true
                } label: {
                    Label(
                        vm.history.isEmpty ? "계산 내역" : "계산 내역 (\(vm.history.count))",
                        systemImage: "clock.arrow.circlepath"
                    )
                }

                Divider()

                Button {
                    vm.copyConvertedAmount()
                } label: {
                    Label("복사", systemImage: "doc.on.doc")
                }

                Button {
                    vm.pasteToTopAmount()
                } label: {
                    Label("붙여넣기", systemImage: "doc.on.clipboard")
                }

                Button {
                    showCustomRateSheet = true
                } label: {
                    Label("자체 환율", systemImage: "paperclip")
                }

                Button {
                    showSettingsSheet = true
                } label: {
                    Label("설정", systemImage: "gearshape")
                }

                Divider()

                Button(role: .cancel) {
                } label: {
                    Label("취소", systemImage: "chevron.down")
                }
            } label: {
                Image(systemName: "ellipsis")
                    .rotationEffect(.degrees(90))
                    .font(.system(size: 18, weight: .medium))
                    .foregroundStyle(.white)
                    .frame(width: 44, height: 44)
                    .background(Color.white.opacity(0.12), in: Circle())
                    .overlay(Circle().stroke(Color.white.opacity(0.18), lineWidth: 0.8))
            }
        }
    }
}

// MARK: - Circular Flat Flag Badge (Zero Clipping)
struct CircularFlagView: View {
    let currency: CurrencyInfo
    var size: CGFloat = 46

    @State private var loadedImage: UIImage?

    var body: some View {
        ZStack {
            if let img = loadedImage {
                switch currency.flagStyle {
                case .fillCenter:
                    Image(uiImage: img)
                        .resizable()
                        .scaledToFill()
                        .frame(width: size, height: size, alignment: .center)

                case .fillLeading:
                    Image(uiImage: img)
                        .resizable()
                        .scaledToFill()
                        .frame(width: size, height: size, alignment: .leading)

                case .fitOnColor(let bgColor):
                    bgColor
                    Image(uiImage: img)
                        .resizable()
                        .scaledToFit()
                        .frame(width: size * 0.90, height: size * 0.90)
                }
            } else {
                // PNG 최초 다운로드 전 또는 완전 오프라인 초기 상태용 깔끔한 폴백
                Color.white.opacity(0.10)
                Text(currency.flag)
                    .font(.system(size: size * 0.56))
            }
        }
        .frame(width: size, height: size)
        .clipShape(Circle())
        .overlay(
            Circle()
                .stroke(Color.white.opacity(0.22), lineWidth: 0.8)
        )
        .task(id: currency.isoCode) {
            if let cached = FlagImageCache.shared.cachedImage(isoCode: currency.isoCode) {
                loadedImage = cached
            } else {
                loadedImage = nil
                loadedImage = await FlagImageCache.shared.loadImage(isoCode: currency.isoCode)
            }
        }
    }
}

// MARK: - Currency Row View
struct CurrencyRowView: View {
    let currency: CurrencyInfo
    let amountText: String
    let isPrimaryInput: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 14) {
                VStack(spacing: 5) {
                    CircularFlagView(currency: currency, size: 46)
                    Text(currency.code)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(.white.opacity(0.92))
                }
                .frame(width: 56)

                Spacer(minLength: 8)

                Text(amountText)
                    .font(.system(size: 50, weight: .light))
                    .foregroundStyle(isPrimaryInput ? .white : .white.opacity(0.92))
                    .lineLimit(1)
                    .minimumScaleFactor(0.30)
                    .multilineTextAlignment(.trailing)
                    .monospacedDigit()
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 12)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

// MARK: - iOS Calculator Style Circle Button
enum CalcButtonVisualStyle {
    case digit, utility, operation

    var baseColor: Color {
        switch self {
        case .digit:     return Color(red: 0.20, green: 0.20, blue: 0.21)
        case .utility:   return Color(red: 0.36, green: 0.36, blue: 0.38)
        case .operation: return Color(red: 1.00, green: 0.62, blue: 0.04)
        }
    }

    var pressedColor: Color {
        switch self {
        case .digit:     return Color(red: 0.35, green: 0.35, blue: 0.37)
        case .utility:   return Color(red: 0.52, green: 0.52, blue: 0.54)
        case .operation: return Color(red: 1.00, green: 0.77, blue: 0.35)
        }
    }
}

struct CalcCircleButtonStyle: ButtonStyle {
    let style: CalcButtonVisualStyle

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .background(
                Circle()
                    .fill(configuration.isPressed ? style.pressedColor : style.baseColor)
            )
            .overlay(
                Circle()
                    .strokeBorder(
                        LinearGradient(
                            colors: [
                                Color.white.opacity(configuration.isPressed ? 0.35 : 0.22),
                                Color.white.opacity(0.03)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 0.9
                    )
            )
            .scaleEffect(configuration.isPressed ? 0.94 : 1.0)
            .animation(.easeOut(duration: 0.11), value: configuration.isPressed)
    }
}

struct CalcButton<Label: View>: View {
    let size: CGFloat
    let style: CalcButtonVisualStyle
    let action: () -> Void
    @ViewBuilder let label: () -> Label

    var body: some View {
        Button(action: action) {
            label()
                .foregroundStyle(.white)
                .frame(width: size, height: size)
        }
        .buttonStyle(CalcCircleButtonStyle(style: style))
    }
}

// MARK: - Calculation History Sheet (계산 내역)
struct HistorySheet: View {
    @ObservedObject var vm: CurrencyViewModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()

                if vm.history.isEmpty {
                    VStack(spacing: 12) {
                        Image(systemName: "clock.arrow.circlepath")
                            .font(.system(size: 38))
                            .foregroundStyle(.white.opacity(0.28))
                        Text("최근 계산 내역이 없습니다")
                            .font(.headline)
                            .foregroundStyle(.white.opacity(0.6))
                        Text("최근 24시간 동안의 계산 내역이 자동 저장됩니다")
                            .font(.caption)
                            .foregroundStyle(.gray)
                    }
                    .padding()
                } else {
                    TimelineView(.periodic(from: .now, by: 30)) { context in
                        List {
                            ForEach(vm.history) { item in
                                Button {
                                    vm.restoreHistory(item)
                                    dismiss()
                                } label: {
                                    historyRow(item, now: context.date)
                                }
                                .buttonStyle(.plain)
                                .listRowBackground(Color.white.opacity(0.05))
                                .listRowSeparatorTint(Color.white.opacity(0.12))
                                .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                                    Button(role: .destructive) {
                                        vm.deleteHistory(id: item.id)
                                    } label: {
                                        Label("삭제", systemImage: "trash")
                                    }
                                }
                            }
                        }
                        .listStyle(.plain)
                        .scrollContentBackground(.hidden)
                    }
                }
            }
            .navigationTitle("계산 내역")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                if !vm.history.isEmpty {
                    ToolbarItem(placement: .topBarLeading) {
                        Button("비우기", role: .destructive) {
                            vm.clearHistory()
                        }
                        .foregroundStyle(.red)
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("닫기") { dismiss() }
                        .foregroundStyle(.orange)
                }
            }
        }
        .presentationDetents([.medium, .large])
        .preferredColorScheme(.dark)
    }

    private func historyRow(_ item: CalcHistoryItem, now: Date) -> some View {
        let topInfo = CurrencyCatalog.info(for: item.topCurrencyCode)
        let bottomInfo = CurrencyCatalog.info(for: item.bottomCurrencyCode)

        return VStack(alignment: .leading, spacing: 6) {
            HStack {
                HStack(spacing: 6) {
                    CircularFlagView(currency: topInfo, size: 18)
                    Text(item.topCurrencyCode)
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.white.opacity(0.8))
                    Text("→")
                        .font(.caption)
                        .foregroundStyle(.gray)
                    CircularFlagView(currency: bottomInfo, size: 18)
                    Text(item.bottomCurrencyCode)
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.white.opacity(0.8))

                    if item.usedCustomRate {
                        Text("자체 환율")
                            .font(.system(size: 10, weight: .semibold))
                            .foregroundStyle(.orange)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(Color.orange.opacity(0.18), in: Capsule())
                    }
                }

                Spacer()

                Text(formatHistoryTimestamp(item.timestamp, now: now))
                    .font(.caption)
                    .foregroundStyle(.gray)
            }

            if item.inputExpression != item.formattedTopResult {
                Text("\(item.inputExpression) =")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.45))
                    .lineLimit(1)
            }

            HStack(alignment: .firstTextBaseline, spacing: 6) {
                Text(item.formattedTopResult)
                    .font(.system(size: 19, weight: .medium))
                    .foregroundStyle(.white)
                    .monospacedDigit()
                Text(item.topCurrencyCode)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.white.opacity(0.6))

                Image(systemName: "equal")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(.orange)
                    .padding(.horizontal, 2)

                Text(item.formattedBottomResult)
                    .font(.system(size: 19, weight: .semibold))
                    .foregroundStyle(Color(red: 1.0, green: 0.72, blue: 0.22))
                    .monospacedDigit()
                Text(item.bottomCurrencyCode)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(Color(red: 1.0, green: 0.72, blue: 0.22).opacity(0.85))
            }
            .lineLimit(1)
            .minimumScaleFactor(0.65)
        }
        .padding(.vertical, 6)
        .contentShape(Rectangle())
    }

    private func formatHistoryTimestamp(_ date: Date, now: Date) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ko_KR")
        formatter.dateFormat = Calendar.current.isDateInToday(date) ? "a h:mm" : "M/d a h:mm"
        let exact = formatter.string(from: date)

        let diff = max(0, Int(now.timeIntervalSince(date)))
        let relative: String
        if diff < 60 {
            relative = "방금"
        } else if diff < 3600 {
            relative = "\(diff / 60)분 전"
        } else {
            relative = "\(diff / 3600)시간 전"
        }
        return "\(exact) · \(relative)"
    }
}

// MARK: - Currency Picker Sheet (통화 선택 화면)
struct CurrencyPickerSheet: View {
    let selectedCode: String
    let onSelect: (String) -> Void

    @Environment(\.dismiss) private var dismiss
    @State private var searchText = ""

    private var filtered: [CurrencyInfo] {
        let q = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !q.isEmpty else { return CurrencyCatalog.all }
        return CurrencyCatalog.all.filter {
            $0.nameKR.localizedCaseInsensitiveContains(q) ||
            $0.nameEN.localizedCaseInsensitiveContains(q) ||
            $0.code.localizedCaseInsensitiveContains(q)
        }
    }

    var body: some View {
        ZStack {
            Color(red: 0.09, green: 0.09, blue: 0.10).ignoresSafeArea()

            VStack(spacing: 12) {
                HStack {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundStyle(Color(red: 1.0, green: 0.72, blue: 0.22))
                            .frame(width: 40, height: 40, alignment: .leading)
                    }

                    Spacer()

                    Text("통화")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(.white)

                    Spacer()

                    Color.clear.frame(width: 40, height: 40)
                }
                .padding(.horizontal, 16)
                .padding(.top, 12)

                HStack(spacing: 8) {
                    TextField("", text: $searchText, prompt: Text("검색").foregroundStyle(.white.opacity(0.35)))
                        .foregroundStyle(.white)
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.never)

                    if !searchText.isEmpty {
                        Button {
                            searchText = ""
                        } label: {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundStyle(.white.opacity(0.4))
                        }
                    }
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 11)
                .background(Color.white.opacity(0.08), in: RoundedRectangle(cornerRadius: 12))
                .padding(.horizontal, 16)

                ScrollView {
                    LazyVStack(spacing: 2) {
                        ForEach(filtered) { item in
                            Button {
                                onSelect(item.code)
                                dismiss()
                            } label: {
                                HStack(spacing: 14) {
                                    CircularFlagView(currency: item, size: 38)

                                    Text(item.nameKR)
                                        .font(.system(size: 17, weight: .regular))
                                        .foregroundStyle(.white)

                                    Spacer()

                                    if item.code == selectedCode {
                                        Image(systemName: "checkmark")
                                            .font(.system(size: 13, weight: .bold))
                                            .foregroundStyle(.white.opacity(0.6))
                                    }

                                    Text(item.code)
                                        .font(.system(size: 15, weight: .semibold))
                                        .foregroundStyle(Color(red: 1.0, green: 0.72, blue: 0.22))
                                        .frame(width: 44, alignment: .trailing)
                                }
                                .padding(.horizontal, 16)
                                .padding(.vertical, 12)
                                .background(
                                    item.code == selectedCode
                                    ? Color.white.opacity(0.07)
                                    : Color.clear
                                )
                                .contentShape(Rectangle())
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.bottom, 24)
                }
            }
        }
        .preferredColorScheme(.dark)
    }
}

// MARK: - Custom Rate Sheet (자체 환율)
struct CustomRateSheet: View {
    @ObservedObject var vm: CurrencyViewModel
    @Environment(\.dismiss) private var dismiss

    @State private var inputRateText: String = ""
    @FocusState private var isFocused: Bool

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()

                VStack(alignment: .leading, spacing: 20) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("현재 시장 환율 (\(vm.marketRateInfo.source.shortLabel))")
                            .font(.subheadline)
                            .foregroundStyle(.gray)
                        Text("1 \(vm.topCurrencyCode) = \(vm.formatRateValue(vm.marketRateInfo.rate)) \(vm.bottomCurrencyCode)")
                            .font(.headline)
                            .foregroundStyle(.white)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.white.opacity(0.08), in: RoundedRectangle(cornerRadius: 14))

                    VStack(alignment: .leading, spacing: 10) {
                        Text("자체 환율 직접 입력")
                            .font(.subheadline)
                            .foregroundStyle(.gray)

                        HStack(spacing: 10) {
                            Text("1 \(vm.topCurrencyCode) =")
                                .font(.title3.weight(.medium))
                                .foregroundStyle(.white)

                            TextField("환율 입력", text: $inputRateText)
                                .keyboardType(.decimalPad)
                                .focused($isFocused)
                                .font(.title3.weight(.semibold))
                                .foregroundStyle(.orange)
                                .multilineTextAlignment(.trailing)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 10)
                                .background(Color.white.opacity(0.1), in: RoundedRectangle(cornerRadius: 10))

                            Text(vm.bottomCurrencyCode)
                                .font(.title3.weight(.medium))
                                .foregroundStyle(.white)
                        }
                    }

                    Button {
                        let cleaned = inputRateText.replacingOccurrences(of: ",", with: "")
                        if let val = Double(cleaned), val > 0 {
                            vm.setCustomRate(val)
                            dismiss()
                        }
                    } label: {
                        Text("자체 환율 적용")
                            .font(.headline)
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(Color.orange, in: RoundedRectangle(cornerRadius: 14))
                    }

                    if vm.activeRateInfo.isCustom {
                        Button(role: .destructive) {
                            vm.removeCustomRateForCurrentPair()
                            dismiss()
                        } label: {
                            Text("자체 환율 해제 (시장 환율 사용)")
                                .font(.subheadline.weight(.semibold))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                                .background(Color.red.opacity(0.16), in: RoundedRectangle(cornerRadius: 14))
                        }
                    }

                    Spacer()
                }
                .padding(20)
            }
            .navigationTitle("자체 환율")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("닫기") { dismiss() }
                        .foregroundStyle(.orange)
                }
            }
            .onAppear {
                inputRateText = String(format: "%g", vm.activeRateInfo.rate)
                isFocused = true
            }
        }
        .presentationDetents([.medium])
        .preferredColorScheme(.dark)
    }
}

// MARK: - Settings Sheet (설정)
struct SettingsSheet: View {
    @ObservedObject var vm: CurrencyViewModel
    @Environment(\.dismiss) private var dismiss

    @State private var showAPIKey = false
    @State private var isTestingExim = false
    @State private var eximTestResult: String?

    var body: some View {
        NavigationStack {
            List {
                Section("표시 및 조작") {
                    Picker("소수점 자리수", selection: $vm.decimalMode) {
                        ForEach(DecimalMode.allCases) { mode in
                            Text(mode.title).tag(mode)
                        }
                    }

                    Toggle("키패드 햅틱 진동", isOn: $vm.hapticEnabled)
                        .tint(.orange)
                }

                Section {
                    HStack {
                        Group {
                            if showAPIKey {
                                TextField("수출입은행 authkey 입력", text: $vm.eximAuthKey)
                            } else {
                                SecureField("수출입은행 authkey 입력", text: $vm.eximAuthKey)
                            }
                        }
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.never)

                        Button {
                            showAPIKey.toggle()
                        } label: {
                            Image(systemName: showAPIKey ? "eye.slash" : "eye")
                                .foregroundStyle(.gray)
                        }
                        .buttonStyle(.borderless)
                    }

                    Button {
                        isTestingExim = true
                        eximTestResult = nil
                        Task {
                            let msg = await vm.testEximbankConnection()
                            eximTestResult = msg
                            isTestingExim = false
                        }
                    } label: {
                        HStack {
                            Text("수출입은행 API 연결 테스트")
                                .foregroundStyle(.orange)
                            Spacer()
                            if isTestingExim {
                                ProgressView()
                            }
                        }
                    }
                    .disabled(isTestingExim)

                    if let msg = eximTestResult {
                        Text(msg)
                            .font(.caption)
                            .foregroundStyle(msg.contains("성공") ? Color.green : Color.red)
                    }
                } header: {
                    Text("서브 환율 API (한국수출입은행)")
                } footer: {
                    Text("메인 Yahoo Finance가 응답하지 않을 때 자동 전환됩니다. 한국수출입은행 Open API(koreaexim.go.kr)에서 무료 인증키를 발급받아 입력해 주세요. (영업일 오전 11시경 갱신 · 주말/공휴일 자동 직전 영업일 조회)")
                }

                if !vm.customRates.isEmpty {
                    Section("저장된 자체 환율") {
                        ForEach(vm.customRates.sorted(by: { $0.key < $1.key }), id: \.key) { key, rate in
                            let parts = key.split(separator: "_")
                            HStack {
                                if parts.count == 2 {
                                    Text("1 \(parts[0]) = \(vm.formatRateValue(rate)) \(parts[1])")
                                } else {
                                    Text("\(key): \(rate)")
                                }
                                Spacer()
                                Button("삭제", role: .destructive) {
                                    vm.removeCustomRate(key: key)
                                }
                                .buttonStyle(.borderless)
                            }
                        }
                    }
                }

                Section("현재 환율 상태") {
                    LabeledContent("메인 API", value: "Yahoo Finance Chart (실시간)")
                    LabeledContent("서브 API", value: "한국수출입은행 (oapi)")
                    LabeledContent("현재 출처", value: vm.activeRateInfo.isCustom ? "자체 환율" : vm.marketRateInfo.source.shortLabel)
                    if vm.marketRateInfo.source != .fallback {
                        LabeledContent("마지막 동기화", value: vm.marketRateInfo.updatedAt.formatted(date: .abbreviated, time: .shortened))
                    }
                }
            }
            .scrollContentBackground(.hidden)
            .background(Color.black)
            .navigationTitle("설정")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("완료") { dismiss() }
                        .foregroundStyle(.orange)
                }
            }
        }
        .preferredColorScheme(.dark)
    }
}
