import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Border: Hashable, Sendable, JSON.Coded {
        public var color: Google.Sheets.Color?
        @Named("colorStyle")
        public var colorStyle: Google.Sheets.ColorStyle?
        public var style: Google.Sheets.Border.Style?
        public var width: Int32?

        public init(color: Google.Sheets.Color? = nil, colorStyle: Google.Sheets.ColorStyle? = nil, style: Google.Sheets.Border.Style? = nil, width: Int32? = nil) {
            self.color = color
            self.colorStyle = colorStyle
            self.style = style
            self.width = width
        }
    }
}

extension Google.Sheets.Border.Style {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STYLE_UNSPECIFIED": .styleUnspecified
            case "DOTTED": .dotted
            case "DASHED": .dashed
            case "SOLID": .solid
            case "SOLID_MEDIUM": .solidMedium
            case "SOLID_THICK": .solidThick
            case "NONE": .none
            case "DOUBLE": .double
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .styleUnspecified: "STYLE_UNSPECIFIED"
        case .dotted: "DOTTED"
        case .dashed: "DASHED"
        case .solid: "SOLID"
        case .solidMedium: "SOLID_MEDIUM"
        case .solidThick: "SOLID_THICK"
        case .none: "NONE"
        case .double: "DOUBLE"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.Border {
    public enum Style: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case styleUnspecified
        case dotted
        case dashed
        case solid
        case solidMedium
        case solidThick
        case none
        case double
        case other(String)
    }
}
