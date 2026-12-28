import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataSourceSheetDimensionRange: Hashable, Sendable, JSON.Coded {
        @Named("columnReferences")
        public var columnReferences: [Google.Sheets.DataSourceColumnReference]?
        @Named("sheetId")
        public var sheetId: Int32?

        public init(columnReferences: [Google.Sheets.DataSourceColumnReference]? = nil, sheetId: Int32? = nil) {
            self.columnReferences = columnReferences
            self.sheetId = sheetId
        }
    }
}
