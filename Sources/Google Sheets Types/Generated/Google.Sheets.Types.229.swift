import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionValue: Hashable, Sendable, JSON.Coded {
        @Named("dropdownStyle")
        public var dropdownStyle: Google.Sheets.DropdownStyle?
        @Named("relativeDate")
        public var relativeDate: Google.Sheets.ConditionValue.RelativeDate?
        @Named("userEnteredValue")
        public var userEnteredValue: String?

        public init(dropdownStyle: Google.Sheets.DropdownStyle? = nil, relativeDate: Google.Sheets.ConditionValue.RelativeDate? = nil, userEnteredValue: String? = nil) {
            self.dropdownStyle = dropdownStyle
            self.relativeDate = relativeDate
            self.userEnteredValue = userEnteredValue
        }
    }
}

extension Google.Sheets.ConditionValue.RelativeDate {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RELATIVE_DATE_UNSPECIFIED": .relativeDateUnspecified
            case "PAST_YEAR": .pastYear
            case "PAST_MONTH": .pastMonth
            case "PAST_WEEK": .pastWeek
            case "YESTERDAY": .yesterday
            case "TODAY": .today
            case "TOMORROW": .tomorrow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .relativeDateUnspecified: "RELATIVE_DATE_UNSPECIFIED"
        case .pastYear: "PAST_YEAR"
        case .pastMonth: "PAST_MONTH"
        case .pastWeek: "PAST_WEEK"
        case .yesterday: "YESTERDAY"
        case .today: "TODAY"
        case .tomorrow: "TOMORROW"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.ConditionValue {
    public enum RelativeDate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case relativeDateUnspecified
        case pastYear
        case pastMonth
        case pastWeek
        case yesterday
        case today
        case tomorrow
        case other(String)
    }
}
