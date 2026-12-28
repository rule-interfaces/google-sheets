public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorValue: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var type: Google.Sheets.ErrorValue.TypeValue?

        public init(message: String? = nil, type: Google.Sheets.ErrorValue.TypeValue? = nil) {
            self.message = message
            self.type = type
        }
    }
}

extension Google.Sheets.ErrorValue.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ERROR_TYPE_UNSPECIFIED": .errorTypeUnspecified
            case "ERROR": .error
            case "NULL_VALUE": .nullValue
            case "DIVIDE_BY_ZERO": .divideByZero
            case "VALUE": .value
            case "REF": .ref
            case "NAME": .name
            case "NUM": .num
            case "N_A": .nA
            case "LOADING": .loading
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .errorTypeUnspecified: "ERROR_TYPE_UNSPECIFIED"
        case .error: "ERROR"
        case .nullValue: "NULL_VALUE"
        case .divideByZero: "DIVIDE_BY_ZERO"
        case .value: "VALUE"
        case .ref: "REF"
        case .name: "NAME"
        case .num: "NUM"
        case .nA: "N_A"
        case .loading: "LOADING"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.ErrorValue {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case errorTypeUnspecified
        case error
        case nullValue
        case divideByZero
        case value
        case ref
        case name
        case num
        case nA
        case loading
        case other(String)
    }
}
