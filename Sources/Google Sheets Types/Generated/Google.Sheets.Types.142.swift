import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SortSpec: Hashable, Sendable, JSON.Coded {
        @Named("backgroundColor")
        public var backgroundColor: Google.Sheets.Color?
        @Named("backgroundColorStyle")
        public var backgroundColorStyle: Google.Sheets.ColorStyle?
        @Named("dataSourceColumnReference")
        public var dataSourceColumnReference: Google.Sheets.DataSourceColumnReference?
        @Named("dimensionIndex")
        public var dimensionIndex: Int32?
        @Named("foregroundColor")
        public var foregroundColor: Google.Sheets.Color?
        @Named("foregroundColorStyle")
        public var foregroundColorStyle: Google.Sheets.ColorStyle?
        @Named("sortOrder")
        public var sortOrder: Google.Sheets.SortSpec.SortOrder?

        public init(
            backgroundColor: Google.Sheets.Color? = nil,
            backgroundColorStyle: Google.Sheets.ColorStyle? = nil,
            dataSourceColumnReference: Google.Sheets.DataSourceColumnReference? = nil,
            dimensionIndex: Int32? = nil,
            foregroundColor: Google.Sheets.Color? = nil,
            foregroundColorStyle: Google.Sheets.ColorStyle? = nil,
            sortOrder: Google.Sheets.SortSpec.SortOrder? = nil
        ) {
            self.backgroundColor = backgroundColor
            self.backgroundColorStyle = backgroundColorStyle
            self.dataSourceColumnReference = dataSourceColumnReference
            self.dimensionIndex = dimensionIndex
            self.foregroundColor = foregroundColor
            self.foregroundColorStyle = foregroundColorStyle
            self.sortOrder = sortOrder
        }
    }
}

extension Google.Sheets.SortSpec.SortOrder {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SORT_ORDER_UNSPECIFIED": .sortOrderUnspecified
            case "ASCENDING": .ascending
            case "DESCENDING": .descending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sortOrderUnspecified: "SORT_ORDER_UNSPECIFIED"
        case .ascending: "ASCENDING"
        case .descending: "DESCENDING"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.SortSpec {
    public enum SortOrder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sortOrderUnspecified
        case ascending
        case descending
        case other(String)
    }
}
