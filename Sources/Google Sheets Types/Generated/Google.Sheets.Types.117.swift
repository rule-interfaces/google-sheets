import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CellFormat: Hashable, Sendable, JSON.Coded {
        @Named("backgroundColor")
        public var backgroundColor: Google.Sheets.Color?
        @Named("backgroundColorStyle")
        public var backgroundColorStyle: Google.Sheets.ColorStyle?
        public var borders: Google.Sheets.Borders?
        @Named("horizontalAlignment")
        public var horizontalAlignment: Google.Sheets.CellFormat.HorizontalAlignment?
        @Named("hyperlinkDisplayType")
        public var hyperlinkDisplayType: Google.Sheets.CellFormat.HyperlinkDisplayType?
        @Named("numberFormat")
        public var numberFormat: Google.Sheets.NumberFormat?
        public var padding: Google.Sheets.Padding?
        @Named("textDirection")
        public var textDirection: Google.Sheets.CellFormat.TextDirection?
        @Named("textFormat")
        public var textFormat: Google.Sheets.TextFormat?
        @Named("textRotation")
        public var textRotation: Google.Sheets.TextRotation?
        @Named("verticalAlignment")
        public var verticalAlignment: Google.Sheets.CellFormat.VerticalAlignment?
        @Named("wrapStrategy")
        public var wrapStrategy: Google.Sheets.CellFormat.WrapStrategy?

        @inline(never)
        public init(
            backgroundColor: Google.Sheets.Color? = nil,
            backgroundColorStyle: Google.Sheets.ColorStyle? = nil,
            borders: Google.Sheets.Borders? = nil,
            horizontalAlignment: Google.Sheets.CellFormat.HorizontalAlignment? = nil,
            hyperlinkDisplayType: Google.Sheets.CellFormat.HyperlinkDisplayType? = nil,
            numberFormat: Google.Sheets.NumberFormat? = nil,
            padding: Google.Sheets.Padding? = nil,
            textDirection: Google.Sheets.CellFormat.TextDirection? = nil,
            textFormat: Google.Sheets.TextFormat? = nil,
            textRotation: Google.Sheets.TextRotation? = nil,
            verticalAlignment: Google.Sheets.CellFormat.VerticalAlignment? = nil,
            wrapStrategy: Google.Sheets.CellFormat.WrapStrategy? = nil
        ) {
            self.backgroundColor = backgroundColor
            self.backgroundColorStyle = backgroundColorStyle
            self.borders = borders
            self.horizontalAlignment = horizontalAlignment
            self.hyperlinkDisplayType = hyperlinkDisplayType
            self.numberFormat = numberFormat
            self.padding = padding
            self.textDirection = textDirection
            self.textFormat = textFormat
            self.textRotation = textRotation
            self.verticalAlignment = verticalAlignment
            self.wrapStrategy = wrapStrategy
        }
    }
}

extension Google.Sheets.CellFormat.HorizontalAlignment {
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

extension Google.Sheets.CellFormat.HyperlinkDisplayType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HYPERLINK_DISPLAY_TYPE_UNSPECIFIED": .hyperlinkDisplayTypeUnspecified
            case "LINKED": .linked
            case "PLAIN_TEXT": .plainText
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hyperlinkDisplayTypeUnspecified: "HYPERLINK_DISPLAY_TYPE_UNSPECIFIED"
        case .linked: "LINKED"
        case .plainText: "PLAIN_TEXT"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.CellFormat.TextDirection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TEXT_DIRECTION_UNSPECIFIED": .textDirectionUnspecified
            case "LEFT_TO_RIGHT": .leftToRight
            case "RIGHT_TO_LEFT": .rightToLeft
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .textDirectionUnspecified: "TEXT_DIRECTION_UNSPECIFIED"
        case .leftToRight: "LEFT_TO_RIGHT"
        case .rightToLeft: "RIGHT_TO_LEFT"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.CellFormat.VerticalAlignment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VERTICAL_ALIGN_UNSPECIFIED": .verticalAlignUnspecified
            case "TOP": .top
            case "MIDDLE": .middle
            case "BOTTOM": .bottom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .verticalAlignUnspecified: "VERTICAL_ALIGN_UNSPECIFIED"
        case .top: "TOP"
        case .middle: "MIDDLE"
        case .bottom: "BOTTOM"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.CellFormat.WrapStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "WRAP_STRATEGY_UNSPECIFIED": .wrapStrategyUnspecified
            case "OVERFLOW_CELL": .overflowCell
            case "LEGACY_WRAP": .legacyWrap
            case "CLIP": .clip
            case "WRAP": .wrap
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .wrapStrategyUnspecified: "WRAP_STRATEGY_UNSPECIFIED"
        case .overflowCell: "OVERFLOW_CELL"
        case .legacyWrap: "LEGACY_WRAP"
        case .clip: "CLIP"
        case .wrap: "WRAP"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.CellFormat {
    public enum HorizontalAlignment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case horizontalAlignUnspecified
        case left
        case center
        case right
        case other(String)
    }
}

extension Google.Sheets.CellFormat {
    public enum HyperlinkDisplayType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hyperlinkDisplayTypeUnspecified
        case linked
        case plainText
        case other(String)
    }
}

extension Google.Sheets.CellFormat {
    public enum TextDirection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case textDirectionUnspecified
        case leftToRight
        case rightToLeft
        case other(String)
    }
}

extension Google.Sheets.CellFormat {
    public enum VerticalAlignment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case verticalAlignUnspecified
        case top
        case middle
        case bottom
        case other(String)
    }
}

extension Google.Sheets.CellFormat {
    public enum WrapStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case wrapStrategyUnspecified
        case overflowCell
        case legacyWrap
        case clip
        case wrap
        case other(String)
    }
}
