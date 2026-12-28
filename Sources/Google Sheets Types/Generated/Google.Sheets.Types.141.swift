import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataValidationRule: Hashable, Sendable, JSON.Coded {
        public var condition: Google.Sheets.BooleanCondition?
        @Named("customUiMode")
        public var customUiMode: Google.Sheets.DataValidationRule.CustomUiMode?
        @Named("inputMessage")
        public var inputMessage: String?
        @Named("showCustomUi")
        public var showCustomUi: Bool?
        public var strict: Bool?

        public init(
            condition: Google.Sheets.BooleanCondition? = nil,
            customUiMode: Google.Sheets.DataValidationRule.CustomUiMode? = nil,
            inputMessage: String? = nil,
            showCustomUi: Bool? = nil,
            strict: Bool? = nil
        ) {
            self.condition = condition
            self.customUiMode = customUiMode
            self.inputMessage = inputMessage
            self.showCustomUi = showCustomUi
            self.strict = strict
        }
    }
}

extension Google.Sheets.DataValidationRule.CustomUiMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CUSTOM_UI_MODE_UNSPECIFIED": .customUiModeUnspecified
            case "ARROW": .arrow
            case "CHIP": .chip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customUiModeUnspecified: "CUSTOM_UI_MODE_UNSPECIFIED"
        case .arrow: "ARROW"
        case .chip: "CHIP"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.DataValidationRule {
    public enum CustomUiMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customUiModeUnspecified
        case arrow
        case chip
        case other(String)
    }
}
