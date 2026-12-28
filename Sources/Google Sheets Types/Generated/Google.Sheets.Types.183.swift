public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NumberFormat: Hashable, Sendable, JSON.Coded {
        public var pattern: String?
        public var type: Google.Sheets.NumberFormat.TypeValue?

        public init(pattern: String? = nil, type: Google.Sheets.NumberFormat.TypeValue? = nil) {
            self.pattern = pattern
            self.type = type
        }
    }
}

extension Google.Sheets.NumberFormat.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NUMBER_FORMAT_TYPE_UNSPECIFIED": .numberFormatTypeUnspecified
            case "TEXT": .text
            case "NUMBER": .number
            case "PERCENT": .percent
            case "CURRENCY": .currency
            case "DATE": .date
            case "TIME": .time
            case "DATE_TIME": .dateTime
            case "SCIENTIFIC": .scientific
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .numberFormatTypeUnspecified: "NUMBER_FORMAT_TYPE_UNSPECIFIED"
        case .text: "TEXT"
        case .number: "NUMBER"
        case .percent: "PERCENT"
        case .currency: "CURRENCY"
        case .date: "DATE"
        case .time: "TIME"
        case .dateTime: "DATE_TIME"
        case .scientific: "SCIENTIFIC"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.NumberFormat {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case numberFormatTypeUnspecified
        case text
        case number
        case percent
        case currency
        case date
        case time
        case dateTime
        case scientific
        case other(String)
    }
}
