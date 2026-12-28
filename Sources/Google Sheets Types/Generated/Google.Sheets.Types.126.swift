import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GridData: Hashable, Sendable, JSON.Coded {
        @Named("columnMetadata")
        public var columnMetadata: [Google.Sheets.DimensionProperties]?
        @Named("rowData")
        public var rowData: [Google.Sheets.RowData]?
        @Named("rowMetadata")
        public var rowMetadata: [Google.Sheets.DimensionProperties]?
        @Named("startColumn")
        public var startColumn: Int32?
        @Named("startRow")
        public var startRow: Int32?

        public init(
            columnMetadata: [Google.Sheets.DimensionProperties]? = nil,
            rowData: [Google.Sheets.RowData]? = nil,
            rowMetadata: [Google.Sheets.DimensionProperties]? = nil,
            startColumn: Int32? = nil,
            startRow: Int32? = nil
        ) {
            self.columnMetadata = columnMetadata
            self.rowData = rowData
            self.rowMetadata = rowMetadata
            self.startColumn = startColumn
            self.startRow = startRow
        }
    }
}
