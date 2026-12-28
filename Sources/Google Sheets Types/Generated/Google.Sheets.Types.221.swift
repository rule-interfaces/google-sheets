import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InterpolationPoint: Hashable, Sendable, JSON.Coded {
        public var color: Google.Sheets.Color?
        @Named("colorStyle")
        public var colorStyle: Google.Sheets.ColorStyle?
        public var type: Google.Sheets.InterpolationPoint.TypeValue?
        public var value: String?

        public init(color: Google.Sheets.Color? = nil, colorStyle: Google.Sheets.ColorStyle? = nil, type: Google.Sheets.InterpolationPoint.TypeValue? = nil, value: String? = nil) {
            self.color = color
            self.colorStyle = colorStyle
            self.type = type
            self.value = value
        }
    }
}

extension Google.Sheets.InterpolationPoint.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INTERPOLATION_POINT_TYPE_UNSPECIFIED": .interpolationPointTypeUnspecified
            case "MIN": .min
            case "MAX": .max
            case "NUMBER": .number
            case "PERCENT": .percent
            case "PERCENTILE": .percentile
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .interpolationPointTypeUnspecified: "INTERPOLATION_POINT_TYPE_UNSPECIFIED"
        case .min: "MIN"
        case .max: "MAX"
        case .number: "NUMBER"
        case .percent: "PERCENT"
        case .percentile: "PERCENTILE"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.InterpolationPoint {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case interpolationPointTypeUnspecified
        case min
        case max
        case number
        case percent
        case percentile
        case other(String)
    }
}
