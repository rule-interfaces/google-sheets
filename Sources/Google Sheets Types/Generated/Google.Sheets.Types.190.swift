import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterSpec: Hashable, Sendable, JSON.Coded {
        @Named("columnIndex")
        public var columnIndex: Int32?
        @Named("dataSourceColumnReference")
        public var dataSourceColumnReference: Google.Sheets.DataSourceColumnReference?
        @Named("filterCriteria")
        public var filterCriteria: Google.Sheets.FilterCriteria?

        public init(columnIndex: Int32? = nil, dataSourceColumnReference: Google.Sheets.DataSourceColumnReference? = nil, filterCriteria: Google.Sheets.FilterCriteria? = nil) {
            self.columnIndex = columnIndex
            self.dataSourceColumnReference = dataSourceColumnReference
            self.filterCriteria = filterCriteria
        }
    }
}
