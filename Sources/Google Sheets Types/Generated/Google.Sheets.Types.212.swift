import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextPosition: Hashable, Sendable, JSON.Coded {
        @Named("horizontalAlignment")
        public var horizontalAlignment: Google.Sheets.TextPosition.HorizontalAlignment?

        public init(horizontalAlignment: Google.Sheets.TextPosition.HorizontalAlignment? = nil) {
            self.horizontalAlignment = horizontalAlignment
        }
    }
}

extension Google.Sheets.TextPosition.HorizontalAlignment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HORIZONTAL_ALIGN_UNSPECIFIED": .horizontalAlignUnspecified
            case "LEFT": .left
            case "CENTER": .center
            case "RIGHT": .right
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .horizontalAlignUnspecified: "HORIZONTAL_ALIGN_UNSPECIFIED"
        case .left: "LEFT"
        case .center: "CENTER"
        case .right: "RIGHT"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.TextPosition {
    public enum HorizontalAlignment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case horizontalAlignUnspecified
        case left
        case center
        case right
        case other(String)
    }
}
