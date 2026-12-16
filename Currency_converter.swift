import SwiftUI
import UIKit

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

// MARK: - Currency Model & Catalog
struct CurrencyInfo: Identifiable, Hashable {
    var id: String { code }
    let code: String
    let nameKR: String
    let nameEN: String
    let flag: String
    let isZeroDecimal: Bool
}

enum CurrencyCatalog {
    static let all: [CurrencyInfo] = [
        CurrencyInfo(code: "KRW", nameKR: "대한민국 원", nameEN: "South Korean Won", flag: "🇰🇷", isZeroDecimal: true),
        CurrencyInfo(code: "USD", nameKR: "미국 달러", nameEN: "US Dollar", flag: "🇺🇸", isZeroDecimal: false),
        CurrencyInfo(code: "CNY", nameKR: "중국 위안화", nameEN: "Chinese Yuan", flag: "🇨🇳", isZeroDecimal: false),
        CurrencyInfo(code: "EUR", nameKR: "유로", nameEN: "Euro", flag: "🇪🇺", isZeroDecimal: false),
        CurrencyInfo(code: "JPY", nameKR: "일본 엔화", nameEN: "Japanese Yen", flag: "🇯🇵", isZeroDecimal: true),
        CurrencyInfo(code: "VND", nameKR: "베트남 동", nameEN: "Vietnamese Dong", flag: "🇻🇳", isZeroDecimal: true),
        CurrencyInfo(code: "THB", nameKR: "태국 바트", nameEN: "Thai Baht", flag: "🇹🇭", isZeroDecimal: false),
        CurrencyInfo(code: "RUB", nameKR: "러시아 루블", nameEN: "Russian Ruble", flag: "🇷🇺", isZeroDecimal: false),
        CurrencyInfo(code: "PHP", nameKR: "필리핀 페소", nameEN: "Philippine Peso", flag: "🇵🇭", isZeroDecimal: false),
        CurrencyInfo(code: "HKD", nameKR: "홍콩 달러", nameEN: "Hong Kong Dollar", flag: "🇭🇰", isZeroDecimal: false),
        CurrencyInfo(code: "UZS", nameKR: "우즈베키스탄 숨", nameEN: "Uzbekistan Som", flag: "🇺🇿", isZeroDecimal: true),
        CurrencyInfo(code: "TWD", nameKR: "신 타이완 달러", nameEN: "New Taiwan Dollar", flag: "🇹🇼", isZeroDecimal: false),
        CurrencyInfo(code: "GBP", nameKR: "영국 파운드", nameEN: "British Pound", flag: "🇬🇧", isZeroDecimal: false),
        CurrencyInfo(code: "CAD", nameKR: "캐나다 달러", nameEN: "Canadian Dollar", flag: "🇨🇦", isZeroDecimal: false),
        CurrencyInfo(code: "AUD", nameKR: "호주 달러", nameEN: "Australian Dollar", flag: "🇦🇺", isZeroDecimal: false),
        CurrencyInfo(code: "CHF", nameKR: "스위스 프랑", nameEN: "Swiss Franc", flag: "🇨🇭", isZeroDecimal: false),
        CurrencyInfo(code: "SGD", nameKR: "싱가포르 달러", nameEN: "Singapore Dollar", flag: "🇸🇬", isZeroDecimal: false),
        CurrencyInfo(code: "MYR", nameKR: "말레이시아 링깃", nameEN: "Malaysian Ringgit", flag: "🇲🇾", isZeroDecimal: false),
        CurrencyInfo(code: "IDR", nameKR: "인도네시아 루피아", nameEN: "Indonesian Rupiah", flag: "🇮🇩", isZeroDecimal: true),
        CurrencyInfo(code: "NZD", nameKR: "뉴질랜드 달러", nameEN: "New Zealand Dollar", flag: "🇳🇿", isZeroDecimal: false),
        CurrencyInfo(code: "INR", nameKR: "인도 루피", nameEN: "Indian Rupee", flag: "🇮🇳", isZeroDecimal: false),
        CurrencyInfo(code: "MXN", nameKR: "멕시코 페소", nameEN: "Mexican Peso", flag: "🇲🇽", isZeroDecimal: false),
        CurrencyInfo(code: "BRL", nameKR: "브라질 헤알", nameEN: "Brazilian Real", flag: "🇧🇷", isZeroDecimal: false),
        CurrencyInfo(code: "TRY", nameKR: "튀르키예 리라", nameEN: "Turkish Lira", flag: "🇹🇷", isZeroDecimal: false),
        CurrencyInfo(code: "AED", nameKR: "아랍에미리트 디르함", nameEN: "UAE Dirham", flag: "🇦🇪", isZeroDecimal: false),
        CurrencyInfo(code: "SAR", nameKR: "사우디 리얄", nameEN: "Saudi Riyal", flag: "🇸🇦", isZeroDecimal: false),
        CurrencyInfo(code: "SEK", nameKR: "스웨덴 크로나", nameEN: "Swedish Krona", flag: "🇸🇪", isZeroDecimal: false),
        CurrencyInfo(code: "NOK", nameKR: "노르웨이 크로네", nameEN: "Norwegian Krone", flag: "🇳🇴", isZeroDecimal: false),
        CurrencyInfo(code: "DKK", nameKR: "덴마크 크로네", nameEN: "Danish Krone", flag: "🇩🇰", isZeroDecimal: false),
        CurrencyInfo(code: "PLN", nameKR: "폴란드 즈워티", nameEN: "Polish Zloty", flag: "🇵🇱", isZeroDecimal: false),
        CurrencyInfo(code: "CZK", nameKR: "체코 코루나", nameEN: "Czech Koruna", flag: "🇨🇿", isZeroDecimal: false),
        CurrencyInfo(code: "HUF", nameKR: "헝가리 포린트", nameEN: "Hungarian Forint", flag: "🇭🇺", isZeroDecimal: true),
        CurrencyInfo(code: "ZAR", nameKR: "남아프리카 랜드", nameEN: "South African Rand", flag: "🇿🇦", isZeroDecimal: false),
        CurrencyInfo(code: "EGP", nameKR: "이집트 파운드", nameEN: "Egyptian Pound", flag: "🇪🇬", isZeroDecimal: false),
        CurrencyInfo(code: "KZT", nameKR: "카자흐스탄 텡게", nameEN: "Kazakhstani Tenge", flag: "🇰🇿", isZeroDecimal: false),
        CurrencyInfo(code: "MNT", nameKR: "몽골 투그릭", nameEN: "Mongolian Tugrik", flag: "🇲🇳", isZeroDecimal: true),
        CurrencyInfo(code: "KHR", nameKR: "캄보디아 리엘", nameEN: "Cambodian Riel", flag: "🇰🇭", isZeroDecimal: true),
        CurrencyInfo(code: "NPR", nameKR: "네팔 루피", nameEN: "Nepalese Rupee", flag: "🇳🇵", isZeroDecimal: false),
        CurrencyInfo(code: "ILS", nameKR: "이스라엘 셰켈", nameEN: "Israeli Shekel", flag: "🇮🇱", isZeroDecimal: false),
        CurrencyInfo(code: "MOP", nameKR: "마카오 파타카", nameEN: "Macanese Pataca", flag: "🇲🇴", isZeroDecimal: false)
    ]

    static func info(for code: String) -> CurrencyInfo {
        all.first { $0.code == code }
            ?? CurrencyInfo(code: code, nameKR: code, nameEN: code, flag: "🏳️", isZeroDecimal: false)
    }

    static let fallbackRatesUSD: [String: Double] = [
        "USD": 1.0, "KRW": 1380.0, "CNY": 7.2, "EUR": 0.92, "JPY": 152.0,
        "VND": 25400.0, "THB": 34.5, "RUB": 92.0, "PHP": 58.0, "HKD": 7.78,
        "UZS": 12700.0, "TWD": 32.0, "GBP": 0.78, "CAD": 1.38, "AUD": 1.52,
        "CHF": 0.88, "SGD": 1.33, "MYR": 4.4, "IDR": 15800.0, "NZD": 1.66,
        "INR": 84.0, "MXN": 19.5, "BRL": 5.6, "TRY": 34.0, "AED": 3.67,
        "SAR": 3.75, "SEK": 10.6, "NOK": 10.9, "DKK": 6.85, "PLN": 4.0,
        "CZK": 23.2, "HUF": 370.0, "ZAR": 18.0, "EGP": 48.5, "KZT": 485.0,
        "MNT": 3400.0, "KHR": 4060.0, "NPR": 134.0, "ILS": 3.7, "MOP": 8.01
    ]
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
private struct OpenERResponse: Decodable {
    let result: String?
    let rates: [String: Double]
}

private struct FawazUSDResponse: Decodable {
    let usd: [String: Double]
}

// MARK: - ViewModel
@MainActor
final class CurrencyViewModel: ObservableObject {
    private enum Keys {
        static let topCurrency = "cc_top_currency"
        static let bottomCurrency = "cc_bottom_currency"
        static let cachedRates = "cc_cached_rates"
        static let lastUpdated = "cc_last_updated"
        static let customRates = "cc_custom_rates"
        static let decimalMode = "cc_decimal_mode"
        static let hapticEnabled = "cc_haptic_enabled"
        static let calcHistory = "cc_calc_history"
    }

    private let historyRetentionSeconds: TimeInterval = 60 * 60 * 24 // 24시간 유지
    private let maxHistoryCount = 30

    @Published var topCurrencyCode: String {
        didSet { UserDefaults.standard.set(topCurrencyCode, forKey: Keys.topCurrency) }
    }
    @Published var bottomCurrencyCode: String {
        didSet { UserDefaults.standard.set(bottomCurrencyCode, forKey: Keys.bottomCurrency) }
    }

    @Published var tokens: [CalcToken] = [.number("1")]
    @Published var justEvaluated: Bool = false

    @Published var ratesUSD: [String: Double] = CurrencyCatalog.fallbackRatesUSD
    @Published var lastUpdated: Date?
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
    private var lastFetchAttempt: Date?
    private var hasUserEdited: Bool = false

    init() {
        let ud = UserDefaults.standard
        self.topCurrencyCode = ud.string(forKey: Keys.topCurrency) ?? "USD"
        self.bottomCurrencyCode = ud.string(forKey: Keys.bottomCurrency) ?? "KRW"
        self.decimalMode = DecimalMode(rawValue: ud.object(forKey: Keys.decimalMode) as? Int ?? -1) ?? .auto
        self.hapticEnabled = ud.object(forKey: Keys.hapticEnabled) as? Bool ?? true

        if let data = ud.data(forKey: Keys.cachedRates),
           let decoded = try? JSONDecoder().decode([String: Double].self, from: data),
           !decoded.isEmpty {
            self.ratesUSD = decoded
        }

        if let savedTime = ud.object(forKey: Keys.lastUpdated) as? Date {
            self.lastUpdated = savedTime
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

    var marketRate: Double {
        if topCurrencyCode == bottomCurrencyCode { return 1.0 }
        let topR = ratesUSD[topCurrencyCode] ?? 1.0
        let bottomR = ratesUSD[bottomCurrencyCode] ?? 1.0
        guard topR > 0 else { return 0 }
        return bottomR / topR
    }

    var activeRateInfo: (rate: Double, isCustom: Bool) {
        if topCurrencyCode == bottomCurrencyCode {
            return (1.0, false)
        }
        let directKey = "\(topCurrencyCode)_\(bottomCurrencyCode)"
        if let custom = customRates[directKey], custom > 0 {
            return (custom, true)
        }
        let inverseKey = "\(bottomCurrencyCode)_\(topCurrencyCode)"
        if let inverse = customRates[inverseKey], inverse > 0 {
            return (1.0 / inverse, true)
        }
        return (marketRate, false)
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
            case .op(let op):
                return op.rawValue
            case .number(let raw):
                return formatRawNumberString(raw)
            }
        }.joined()
    }

    var formattedBottomDisplay: String {
        formatConvertedValue(convertedBottomValue, bottomCurrency: bottomCurrency)
    }

    private func formatConvertedValue(_ value: Double, bottomCurrency: CurrencyInfo) -> String {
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
        case .zero:
            formatter.maximumFractionDigits = 0
        case .two:
            formatter.maximumFractionDigits = 2
        case .four:
            formatter.maximumFractionDigits = 4
        }
        return formatter.string(from: NSNumber(value: value)) ?? "0"
    }

    var formattedUnitRateLine: String {
        let rate = activeRateInfo.rate
        let formatted = formatRateValue(rate)
        return "1 \(topCurrencyCode) = \(formatted) \(bottomCurrencyCode)"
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
            return "환율 업데이트 중..."
        }
        if activeRateInfo.isCustom {
            return "자체 환율 적용 중"
        }
        guard let updated = lastUpdated else {
            return isOffline ? "오프라인 (기본 환율)" : "업데이트 대기"
        }
        let diff = max(0, Int(now.timeIntervalSince(updated)))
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
        return isOffline ? "\(timeStr) · 오프라인" : timeStr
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

        // 바로 직전 내역과 완전히 동일하면 중복 저장 생략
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
        topCurrencyCode = item.topCurrencyCode
        bottomCurrencyCode = item.bottomCurrencyCode
        tokens = [.number(item.rawResultValue)]
        justEvaluated = false
        hasUserEdited = false
        showToast("계산 내역을 불러왔습니다")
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
    }

    func selectCurrency(isTop: Bool, code: String) {
        recordCurrentToHistory()
        if isTop {
            topCurrencyCode = code
        } else {
            bottomCurrencyCode = code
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

    // MARK: - Networking & Offline Cache
    func fetchRates(force: Bool = false) async {
        if isLoading { return }
        if !force, let last = lastFetchAttempt, Date().timeIntervalSince(last) < 5 {
            return
        }
        lastFetchAttempt = Date()
        isLoading = true
        defer { isLoading = false }

        if let fetched = await fetchFromOpenER() {
            applyFetchedRates(fetched, showFeedback: force)
            return
        }
        if let fetched = await fetchFromFawazCDN() {
            applyFetchedRates(fetched, showFeedback: force)
            return
        }

        isOffline = true
        if force {
            showToast("인터넷 연결 없음 · 최근 환율 유지")
        }
    }

    private func fetchFromOpenER() async -> [String: Double]? {
        guard let url = URL(string: "https://open.er-api.com/v6/latest/USD") else { return nil }
        var req = URLRequest(url: url, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: 8)
        req.httpMethod = "GET"
        do {
            let (data, response) = try await URLSession.shared.data(for: req)
            guard (response as? HTTPURLResponse)?.statusCode == 200 else { return nil }
            let decoded = try JSONDecoder().decode(OpenERResponse.self, from: data)
            return decoded.rates.isEmpty ? nil : decoded.rates
        } catch {
            return nil
        }
    }

    private func fetchFromFawazCDN() async -> [String: Double]? {
        guard let url = URL(string: "https://cdn.jsdelivr.net/npm/@fawazahmed0/currency-api@latest/v1/currencies/usd.json") else { return nil }
        var req = URLRequest(url: url, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: 8)
        req.httpMethod = "GET"
        do {
            let (data, response) = try await URLSession.shared.data(for: req)
            guard (response as? HTTPURLResponse)?.statusCode == 200 else { return nil }
            let decoded = try JSONDecoder().decode(FawazUSDResponse.self, from: data)
            var upper: [String: Double] = [:]
            for (k, v) in decoded.usd {
                upper[k.uppercased()] = v
            }
            return upper.isEmpty ? nil : upper
        } catch {
            return nil
        }
    }

    private func applyFetchedRates(_ newRates: [String: Double], showFeedback: Bool) {
        self.ratesUSD = newRates
        self.lastUpdated = Date()
        self.isOffline = false

        let ud = UserDefaults.standard
        if let encoded = try? JSONEncoder().encode(newRates) {
            ud.set(encoded, forKey: Keys.cachedRates)
        }
        ud.set(self.lastUpdated, forKey: Keys.lastUpdated)

        if showFeedback {
            showToast("최신 환율 업데이트 완료")
        }
    }

    private func saveCustomRates() {
        if let data = try? JSONEncoder().encode(customRates) {
            UserDefaults.standard.set(data, forKey: Keys.customRates)
        }
    }

    func showToast(_ message: String) {
        toastTask?.cancel()
        withAnimation(.spring(duration: 0.25)) {
            toastMessage = message
        }
        toastTask = Task {
            try? await Task.sleep(for: .seconds(1.8))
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
            case .number(let str):
                values.append(Double(str) ?? 0)
            case .op(let op):
                ops.append(op)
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
                if nextVal == 0 {
                    reducedValues[reducedValues.count - 1] = 0
                } else {
                    reducedValues[reducedValues.count - 1] /= nextVal
                }
            case .add, .subtract:
                reducedOps.append(op)
                reducedValues.append(nextVal)
            }
        }

        var result = reducedValues[0]
        for i in 0..<reducedOps.count {
            switch reducedOps[i] {
            case .add: result += reducedValues[i + 1]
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
            let horizontalPadding: CGFloat = 16
            let spacing: CGFloat = 12
            let maxWidthButton = (geo.size.width - horizontalPadding * 2 - spacing * 3) / 4
            let maxHeightButton = (geo.size.height * 0.56 - spacing * 4) / 5
            let buttonSize = max(56, min(maxWidthButton, maxHeightButton))

            ZStack(alignment: .top) {
                Color.black.ignoresSafeArea()

                VStack(spacing: 0) {
                    Spacer(minLength: 8)

                    // 상단 통화 변환 영역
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
                            .padding(.horizontal, 20)

                        CurrencyRowView(
                            currency: vm.bottomCurrency,
                            amountText: vm.formattedBottomDisplay,
                            isPrimaryInput: false
                        ) {
                            vm.triggerHaptic()
                            pickerTarget = .bottom
                        }
                    }
                    .padding(.bottom, 16)

                    // 아이폰 기본 계산기 스타일 원형 키패드
                    VStack(spacing: spacing) {
                        HStack(spacing: spacing) {
                            CalcButton(size: buttonSize, style: .utility, action: vm.backspace) {
                                Image(systemName: "delete.left")
                                    .font(.system(size: buttonSize * 0.34, weight: .regular))
                            }
                            CalcButton(size: buttonSize, style: .utility, action: vm.clearAll) {
                                Text("C")
                                    .font(.system(size: buttonSize * 0.40, weight: .regular))
                            }
                            CalcButton(size: buttonSize, style: .utility, action: vm.swapCurrencies) {
                                Image(systemName: "arrow.up.arrow.down")
                                    .font(.system(size: buttonSize * 0.34, weight: .medium))
                            }
                            CalcButton(size: buttonSize, style: .operation) {
                                vm.inputOperator(.divide)
                            } label: {
                                Image(systemName: "divide")
                                    .font(.system(size: buttonSize * 0.38, weight: .medium))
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
                                    .font(.system(size: buttonSize * 0.38, weight: .medium))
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
                                    .font(.system(size: buttonSize * 0.38, weight: .medium))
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
                                    .font(.system(size: buttonSize * 0.38, weight: .medium))
                            }
                        }

                        HStack(spacing: spacing) {
                            CalcButton(size: buttonSize, style: .digit, action: vm.toggleSign) {
                                Image(systemName: "plus.forwardslash.minus")
                                    .font(.system(size: buttonSize * 0.34, weight: .regular))
                            }
                            digitButton("0", size: buttonSize)
                            CalcButton(size: buttonSize, style: .digit, action: vm.inputDecimal) {
                                Text(".")
                                    .font(.system(size: buttonSize * 0.44, weight: .regular))
                                    .offset(y: -buttonSize * 0.04)
                            }
                            CalcButton(size: buttonSize, style: .operation, action: vm.evaluateEquals) {
                                Image(systemName: "equal")
                                    .font(.system(size: buttonSize * 0.38, weight: .medium))
                            }
                        }
                    }
                    .padding(.horizontal, horizontalPadding)

                    bottomStatusBar
                        .padding(.top, 14)
                        .padding(.bottom, 6)
                        .padding(.horizontal, 20)
                }

                if let toast = vm.toastMessage {
                    Text(toast)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(.ultraThinMaterial, in: Capsule())
                        .overlay(Capsule().stroke(Color.white.opacity(0.2), lineWidth: 0.8))
                        .padding(.top, 12)
                        .transition(.move(edge: .top).combined(with: .opacity))
                }
            }
        }
        .task {
            await vm.fetchRates()
        }
        .onChange(of: scenePhase) { _, newPhase in
            if newPhase == .active {
                vm.pruneExpiredHistory()
                Task { await vm.fetchRates() }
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
                .font(.system(size: size * 0.43, weight: .regular))
        }
    }

    private var bottomStatusBar: some View {
        HStack {
            // 좌측 하단: 환율 새로고침 버튼
            Button {
                vm.triggerHaptic()
                Task { await vm.fetchRates(force: true) }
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

            Spacer()

            // 중앙: 기준 환율 및 업데이트 시간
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
                }
            }

            Spacer()

            // 우측 하단: 간단 설정창 메뉴 (계산 내역 포함)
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
                HStack(spacing: 5) {
                    Text("\(topInfo.flag) \(item.topCurrencyCode) → \(bottomInfo.flag) \(item.bottomCurrencyCode)")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.white.opacity(0.75))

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
                    CircularFlagView(flag: currency.flag, size: 44)
                    Text(currency.code)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(.white.opacity(0.9))
                }
                .frame(width: 56)

                Spacer(minLength: 8)

                Text(amountText)
                    .font(.system(size: 46, weight: .light))
                    .foregroundStyle(isPrimaryInput ? .white : .white.opacity(0.92))
                    .lineLimit(1)
                    .minimumScaleFactor(0.32)
                    .multilineTextAlignment(.trailing)
                    .monospacedDigit()
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 14)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Circular Flag Badge
struct CircularFlagView: View {
    let flag: String
    var size: CGFloat = 44

    var body: some View {
        Text(flag)
            .font(.system(size: size * 1.32))
            .frame(width: size, height: size)
            .background(Color.white.opacity(0.08))
            .clipShape(Circle())
            .overlay(
                Circle()
                    .stroke(Color.white.opacity(0.18), lineWidth: 0.8)
            )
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
                                    CircularFlagView(flag: item.flag, size: 38)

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
                        Text("현재 시장 환율")
                            .font(.subheadline)
                            .foregroundStyle(.gray)
                        Text("1 \(vm.topCurrencyCode) = \(vm.formatRateValue(vm.marketRate)) \(vm.bottomCurrencyCode)")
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
                let current = vm.activeRateInfo.rate
                inputRateText = String(format: "%g", current)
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

                Section("환율 데이터") {
                    LabeledContent("출처", value: "ExchangeRate-API / jsDelivr")
                    if let updated = vm.lastUpdated {
                        LabeledContent("마지막 동기화", value: updated.formatted(date: .abbreviated, time: .shortened))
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
