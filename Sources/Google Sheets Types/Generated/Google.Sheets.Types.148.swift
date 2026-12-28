import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlicerSpec: Hashable, Sendable, JSON.Coded {
        @Named("applyToPivotTables")
        public var applyToPivotTables: Bool?
        @Named("backgroundColor")
        public var backgroundColor: Google.Sheets.Color?
        @Named("backgroundColorStyle")
        public var backgroundColorStyle: Google.Sheets.ColorStyle?
        @Named("columnIndex")
        public var columnIndex: Int32?
        @Named("dataRange")
        public var dataRange: Google.Sheets.GridRange?
        @Named("filterCriteria")
        public var filterCriteria: Google.Sheets.FilterCriteria?
        @Named("horizontalAlignment")
        public var horizontalAlignment: Google.Sheets.SlicerSpec.HorizontalAlignment?
        @Named("textFormat")
        public var textFormat: Google.Sheets.TextFormat?
        public var title: String?

        @inline(never)
        public init(
            applyToPivotTables: Bool? = nil,
            backgroundColor: Google.Sheets.Color? = nil,
            backgroundColorStyle: Google.Sheets.ColorStyle? = nil,
            columnIndex: Int32? = nil,
            dataRange: Google.Sheets.GridRange? = nil,
            filterCriteria: Google.Sheets.FilterCriteria? = nil,
            horizontalAlignment: Google.Sheets.SlicerSpec.HorizontalAlignment? = nil,
            textFormat: Google.Sheets.TextFormat? = nil,
            title: String? = nil
        ) {
            self.applyToPivotTables = applyToPivotTables
            self.backgroundColor = backgroundColor
            self.backgroundColorStyle = backgroundColorStyle
            self.columnIndex = columnIndex
            self.dataRange = dataRange
            self.filterCriteria = filterCriteria
            self.horizontalAlignment = horizontalAlignment
            self.textFormat = textFormat
            self.title = title
        }
    }
}

extension Google.Sheets.SlicerSpec.HorizontalAlignment {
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

extension Google.Sheets.SlicerSpec {
    public enum HorizontalAlignment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case horizontalAlignUnspecified
        case left
        case center
        case right
        case other(String)
    }
}
