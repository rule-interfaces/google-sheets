import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PivotGroup: Hashable, Sendable, JSON.Coded {
        @Named("dataSourceColumnReference")
        public var dataSourceColumnReference: Google.Sheets.DataSourceColumnReference?
        @Named("groupLimit")
        public var groupLimit: Google.Sheets.PivotGroupLimit?
        @Named("groupRule")
        public var groupRule: Google.Sheets.PivotGroupRule?
        public var label: String?
        @Named("repeatHeadings")
        public var repeatHeadings: Bool?
        @Named("showTotals")
        public var showTotals: Bool?
        @Named("sortOrder")
        public var sortOrder: Google.Sheets.PivotGroup.SortOrder?
        @Named("sourceColumnOffset")
        public var sourceColumnOffset: Int32?
        @Named("valueBucket")
        public var valueBucket: Google.Sheets.PivotGroupSortValueBucket?
        @Named("valueMetadata")
        public var valueMetadata: [Google.Sheets.PivotGroupValueMetadata]?

        public init(
            dataSourceColumnReference: Google.Sheets.DataSourceColumnReference? = nil,
            groupLimit: Google.Sheets.PivotGroupLimit? = nil,
            groupRule: Google.Sheets.PivotGroupRule? = nil,
            label: String? = nil,
            repeatHeadings: Bool? = nil,
            showTotals: Bool? = nil,
            sortOrder: Google.Sheets.PivotGroup.SortOrder? = nil,
            sourceColumnOffset: Int32? = nil,
            valueBucket: Google.Sheets.PivotGroupSortValueBucket? = nil,
            valueMetadata: [Google.Sheets.PivotGroupValueMetadata]? = nil
        ) {
            self.dataSourceColumnReference = dataSourceColumnReference
            self.groupLimit = groupLimit
            self.groupRule = groupRule
            self.label = label
            self.repeatHeadings = repeatHeadings
            self.showTotals = showTotals
            self.sortOrder = sortOrder
            self.sourceColumnOffset = sourceColumnOffset
            self.valueBucket = valueBucket
            self.valueMetadata = valueMetadata
        }
    }
}

extension Google.Sheets.PivotGroup.SortOrder {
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

extension Google.Sheets.PivotGroup {
    public enum SortOrder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sortOrderUnspecified
        case ascending
        case descending
        case other(String)
    }
}
