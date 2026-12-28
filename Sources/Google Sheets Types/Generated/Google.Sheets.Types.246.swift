import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersonProperties: Hashable, Sendable, JSON.Coded {
        @Named("displayFormat")
        public var displayFormat: Google.Sheets.PersonProperties.DisplayFormat?
        public var email: String?

        public init(displayFormat: Google.Sheets.PersonProperties.DisplayFormat? = nil, email: String? = nil) {
            self.displayFormat = displayFormat
            self.email = email
        }
    }
}

extension Google.Sheets.PersonProperties.DisplayFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISPLAY_FORMAT_UNSPECIFIED": .displayFormatUnspecified
            case "DEFAULT": .`default`
            case "LAST_NAME_COMMA_FIRST_NAME": .lastNameCommaFirstName
            case "EMAIL": .email
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .displayFormatUnspecified: "DISPLAY_FORMAT_UNSPECIFIED"
        case .`default`: "DEFAULT"
        case .lastNameCommaFirstName: "LAST_NAME_COMMA_FIRST_NAME"
        case .email: "EMAIL"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.PersonProperties {
    public enum DisplayFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case displayFormatUnspecified
        case `default`
        case lastNameCommaFirstName
        case email
        case other(String)
    }
}
