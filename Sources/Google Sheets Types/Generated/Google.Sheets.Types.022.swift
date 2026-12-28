import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpreadsheetProperties: Hashable, Sendable, JSON.Coded {
        @Named("autoRecalc")
        public var autoRecalc: Google.Sheets.SpreadsheetProperties.AutoRecalc?
        @Named("defaultFormat")
        public var defaultFormat: Google.Sheets.CellFormat?
        @Named("importFunctionsExternalUrlAccessAllowed")
        public var importFunctionsExternalUrlAccessAllowed: Bool?
        @Named("iterativeCalculationSettings")
        public var iterativeCalculationSettings: Google.Sheets.IterativeCalculationSettings?
        public var locale: String?
        @Named("spreadsheetTheme")
        public var spreadsheetTheme: Google.Sheets.SpreadsheetTheme?
        @Named("timeZone")
        public var timeZone: String?
        public var title: String?

        @inline(never)
        public init(
            autoRecalc: Google.Sheets.SpreadsheetProperties.AutoRecalc? = nil,
            defaultFormat: Google.Sheets.CellFormat? = nil,
            importFunctionsExternalUrlAccessAllowed: Bool? = nil,
            iterativeCalculationSettings: Google.Sheets.IterativeCalculationSettings? = nil,
            locale: String? = nil,
            spreadsheetTheme: Google.Sheets.SpreadsheetTheme? = nil,
            timeZone: String? = nil,
            title: String? = nil
        ) {
            self.autoRecalc = autoRecalc
            self.defaultFormat = defaultFormat
            self.importFunctionsExternalUrlAccessAllowed = importFunctionsExternalUrlAccessAllowed
            self.iterativeCalculationSettings = iterativeCalculationSettings
            self.locale = locale
            self.spreadsheetTheme = spreadsheetTheme
            self.timeZone = timeZone
            self.title = title
        }
    }
}

extension Google.Sheets.SpreadsheetProperties.AutoRecalc {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RECALCULATION_INTERVAL_UNSPECIFIED": .recalculationIntervalUnspecified
            case "ON_CHANGE": .onChange
            case "MINUTE": .minute
            case "HOUR": .hour
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .recalculationIntervalUnspecified: "RECALCULATION_INTERVAL_UNSPECIFIED"
        case .onChange: "ON_CHANGE"
        case .minute: "MINUTE"
        case .hour: "HOUR"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.SpreadsheetProperties {
    public enum AutoRecalc: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case recalculationIntervalUnspecified
        case onChange
        case minute
        case hour
        case other(String)
    }
}
