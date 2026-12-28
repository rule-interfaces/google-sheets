import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextToColumnsRequest: Hashable, Sendable, JSON.Coded {
        public var delimiter: String?
        @Named("delimiterType")
        public var delimiterType: Google.Sheets.TextToColumnsRequest.DelimiterType?
        public var source: Google.Sheets.GridRange?

        public init(delimiter: String? = nil, delimiterType: Google.Sheets.TextToColumnsRequest.DelimiterType? = nil, source: Google.Sheets.GridRange? = nil) {
            self.delimiter = delimiter
            self.delimiterType = delimiterType
            self.source = source
        }
    }
}

extension Google.Sheets.TextToColumnsRequest.DelimiterType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DELIMITER_TYPE_UNSPECIFIED": .delimiterTypeUnspecified
            case "COMMA": .comma
            case "SEMICOLON": .semicolon
            case "PERIOD": .period
            case "SPACE": .space
            case "CUSTOM": .custom
            case "AUTODETECT": .autodetect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delimiterTypeUnspecified: "DELIMITER_TYPE_UNSPECIFIED"
        case .comma: "COMMA"
        case .semicolon: "SEMICOLON"
        case .period: "PERIOD"
        case .space: "SPACE"
        case .custom: "CUSTOM"
        case .autodetect: "AUTODETECT"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.TextToColumnsRequest {
    public enum DelimiterType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delimiterTypeUnspecified
        case comma
        case semicolon
        case period
        case space
        case custom
        case autodetect
        case other(String)
    }
}
