import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PivotFilterSpec: Hashable, Sendable, JSON.Coded {
        @Named("columnOffsetIndex")
        public var columnOffsetIndex: Int32?
        @Named("dataSourceColumnReference")
        public var dataSourceColumnReference: Google.Sheets.DataSourceColumnReference?
        @Named("filterCriteria")
        public var filterCriteria: Google.Sheets.PivotFilterCriteria?

        public init(columnOffsetIndex: Int32? = nil, dataSourceColumnReference: Google.Sheets.DataSourceColumnReference? = nil, filterCriteria: Google.Sheets.PivotFilterCriteria? = nil) {
            self.columnOffsetIndex = columnOffsetIndex
            self.dataSourceColumnReference = dataSourceColumnReference
            self.filterCriteria = filterCriteria
        }
    }
}
