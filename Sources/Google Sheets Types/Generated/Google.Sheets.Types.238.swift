import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BaselineValueFormat: Hashable, Sendable, JSON.Coded {
        @Named("comparisonType")
        public var comparisonType: Google.Sheets.BaselineValueFormat.ComparisonType?
        public var description: String?
        @Named("negativeColor")
        public var negativeColor: Google.Sheets.Color?
        @Named("negativeColorStyle")
        public var negativeColorStyle: Google.Sheets.ColorStyle?
        public var position: Google.Sheets.TextPosition?
        @Named("positiveColor")
        public var positiveColor: Google.Sheets.Color?
        @Named("positiveColorStyle")
        public var positiveColorStyle: Google.Sheets.ColorStyle?
        @Named("textFormat")
        public var textFormat: Google.Sheets.TextFormat?

        public init(
            comparisonType: Google.Sheets.BaselineValueFormat.ComparisonType? = nil,
            description: String? = nil,
            negativeColor: Google.Sheets.Color? = nil,
            negativeColorStyle: Google.Sheets.ColorStyle? = nil,
            position: Google.Sheets.TextPosition? = nil,
            positiveColor: Google.Sheets.Color? = nil,
            positiveColorStyle: Google.Sheets.ColorStyle? = nil,
            textFormat: Google.Sheets.TextFormat? = nil
        ) {
            self.comparisonType = comparisonType
            self.description = description
            self.negativeColor = negativeColor
            self.negativeColorStyle = negativeColorStyle
            self.position = position
            self.positiveColor = positiveColor
            self.positiveColorStyle = positiveColorStyle
            self.textFormat = textFormat
        }
    }
}

extension Google.Sheets.BaselineValueFormat.ComparisonType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPARISON_TYPE_UNDEFINED": .comparisonTypeUndefined
            case "ABSOLUTE_DIFFERENCE": .absoluteDifference
            case "PERCENTAGE_DIFFERENCE": .percentageDifference
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .comparisonTypeUndefined: "COMPARISON_TYPE_UNDEFINED"
        case .absoluteDifference: "ABSOLUTE_DIFFERENCE"
        case .percentageDifference: "PERCENTAGE_DIFFERENCE"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.BaselineValueFormat {
    public enum ComparisonType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case comparisonTypeUndefined
        case absoluteDifference
        case percentageDifference
        case other(String)
    }
}
