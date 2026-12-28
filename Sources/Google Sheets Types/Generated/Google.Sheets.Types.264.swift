public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChartDateTimeRule: Hashable, Sendable, JSON.Coded {
        public var type: Google.Sheets.ChartDateTimeRule.TypeValue?

        public init(type: Google.Sheets.ChartDateTimeRule.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension Google.Sheets.ChartDateTimeRule.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CHART_DATE_TIME_RULE_TYPE_UNSPECIFIED": .chartDateTimeRuleTypeUnspecified
            case "SECOND": .second
            case "MINUTE": .minute
            case "HOUR": .hour
            case "HOUR_MINUTE": .hourMinute
            case "HOUR_MINUTE_AMPM": .hourMinuteAmpm
            case "DAY_OF_WEEK": .dayOfWeek
            case "DAY_OF_YEAR": .dayOfYear
            case "DAY_OF_MONTH": .dayOfMonth
            case "DAY_MONTH": .dayMonth
            case "MONTH": .month
            case "QUARTER": .quarter
            case "YEAR": .year
            case "YEAR_MONTH": .yearMonth
            case "YEAR_QUARTER": .yearQuarter
            case "YEAR_MONTH_DAY": .yearMonthDay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .chartDateTimeRuleTypeUnspecified: "CHART_DATE_TIME_RULE_TYPE_UNSPECIFIED"
        case .second: "SECOND"
        case .minute: "MINUTE"
        case .hour: "HOUR"
        case .hourMinute: "HOUR_MINUTE"
        case .hourMinuteAmpm: "HOUR_MINUTE_AMPM"
        case .dayOfWeek: "DAY_OF_WEEK"
        case .dayOfYear: "DAY_OF_YEAR"
        case .dayOfMonth: "DAY_OF_MONTH"
        case .dayMonth: "DAY_MONTH"
        case .month: "MONTH"
        case .quarter: "QUARTER"
        case .year: "YEAR"
        case .yearMonth: "YEAR_MONTH"
        case .yearQuarter: "YEAR_QUARTER"
        case .yearMonthDay: "YEAR_MONTH_DAY"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.ChartDateTimeRule {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chartDateTimeRuleTypeUnspecified
        case second
        case minute
        case hour
        case hourMinute
        case hourMinuteAmpm
        case dayOfWeek
        case dayOfYear
        case dayOfMonth
        case dayMonth
        case month
        case quarter
        case year
        case yearMonth
        case yearQuarter
        case yearMonthDay
        case other(String)
    }
}
