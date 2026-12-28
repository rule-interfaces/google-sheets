public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineStyle: Hashable, Sendable, JSON.Coded {
        public var type: Google.Sheets.LineStyle.TypeValue?
        public var width: Int32?

        public init(type: Google.Sheets.LineStyle.TypeValue? = nil, width: Int32? = nil) {
            self.type = type
            self.width = width
        }
    }
}

extension Google.Sheets.LineStyle.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LINE_DASH_TYPE_UNSPECIFIED": .lineDashTypeUnspecified
            case "INVISIBLE": .invisible
            case "CUSTOM": .custom
            case "SOLID": .solid
            case "DOTTED": .dotted
            case "MEDIUM_DASHED": .mediumDashed
            case "MEDIUM_DASHED_DOTTED": .mediumDashedDotted
            case "LONG_DASHED": .longDashed
            case "LONG_DASHED_DOTTED": .longDashedDotted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lineDashTypeUnspecified: "LINE_DASH_TYPE_UNSPECIFIED"
        case .invisible: "INVISIBLE"
        case .custom: "CUSTOM"
        case .solid: "SOLID"
        case .dotted: "DOTTED"
        case .mediumDashed: "MEDIUM_DASHED"
        case .mediumDashedDotted: "MEDIUM_DASHED_DOTTED"
        case .longDashed: "LONG_DASHED"
        case .longDashedDotted: "LONG_DASHED_DOTTED"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.LineStyle {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lineDashTypeUnspecified
        case invisible
        case custom
        case solid
        case dotted
        case mediumDashed
        case mediumDashedDotted
        case longDashed
        case longDashedDotted
        case other(String)
    }
}
