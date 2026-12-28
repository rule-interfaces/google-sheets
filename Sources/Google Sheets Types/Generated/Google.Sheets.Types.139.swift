import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GridCoordinate: Hashable, Sendable, JSON.Coded {
        @Named("columnIndex")
        public var columnIndex: Int32?
        @Named("rowIndex")
        public var rowIndex: Int32?
        @Named("sheetId")
        public var sheetId: Int32?

        public init(columnIndex: Int32? = nil, rowIndex: Int32? = nil, sheetId: Int32? = nil) {
            self.columnIndex = columnIndex
            self.rowIndex = rowIndex
            self.sheetId = sheetId
        }
    }
}
