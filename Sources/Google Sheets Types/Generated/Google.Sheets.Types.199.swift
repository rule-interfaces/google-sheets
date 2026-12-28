import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataSourceTable: Hashable, Sendable, JSON.Coded {
        @Named("columnSelectionType")
        public var columnSelectionType: Google.Sheets.DataSourceTable.ColumnSelectionType?
        public var columns: [Google.Sheets.DataSourceColumnReference]?
        @Named("dataExecutionStatus")
        public var dataExecutionStatus: Google.Sheets.DataExecutionStatus?
        @Named("dataSourceId")
        public var dataSourceId: String?
        @Named("filterSpecs")
        public var filterSpecs: [Google.Sheets.FilterSpec]?
        @Named("rowLimit")
        public var rowLimit: Int32?
        @Named("sortSpecs")
        public var sortSpecs: [Google.Sheets.SortSpec]?

        public init(
            columnSelectionType: Google.Sheets.DataSourceTable.ColumnSelectionType? = nil,
            columns: [Google.Sheets.DataSourceColumnReference]? = nil,
            dataExecutionStatus: Google.Sheets.DataExecutionStatus? = nil,
            dataSourceId: String? = nil,
            filterSpecs: [Google.Sheets.FilterSpec]? = nil,
            rowLimit: Int32? = nil,
            sortSpecs: [Google.Sheets.SortSpec]? = nil
        ) {
            self.columnSelectionType = columnSelectionType
            self.columns = columns
            self.dataExecutionStatus = dataExecutionStatus
            self.dataSourceId = dataSourceId
            self.filterSpecs = filterSpecs
            self.rowLimit = rowLimit
            self.sortSpecs = sortSpecs
        }
    }
}

extension Google.Sheets.DataSourceTable.ColumnSelectionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATA_SOURCE_TABLE_COLUMN_SELECTION_TYPE_UNSPECIFIED": .dataSourceTableColumnSelectionTypeUnspecified
            case "SELECTED": .selected
            case "SYNC_ALL": .syncAll
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dataSourceTableColumnSelectionTypeUnspecified: "DATA_SOURCE_TABLE_COLUMN_SELECTION_TYPE_UNSPECIFIED"
        case .selected: "SELECTED"
        case .syncAll: "SYNC_ALL"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.DataSourceTable {
    public enum ColumnSelectionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataSourceTableColumnSelectionTypeUnspecified
        case selected
        case syncAll
        case other(String)
    }
}
