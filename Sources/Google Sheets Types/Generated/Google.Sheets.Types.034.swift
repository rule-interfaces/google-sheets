import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateValuesByDataFilterResponse: Hashable, Sendable, JSON.Coded {
        @Named("dataFilter")
        public var dataFilter: Google.Sheets.DataFilter?
        @Named("updatedCells")
        public var updatedCells: Int32?
        @Named("updatedColumns")
        public var updatedColumns: Int32?
        @Named("updatedData")
        public var updatedData: Google.Sheets.ValueRange?
        @Named("updatedRange")
        public var updatedRange: String?
        @Named("updatedRows")
        public var updatedRows: Int32?

        public init(
            dataFilter: Google.Sheets.DataFilter? = nil,
            updatedCells: Int32? = nil,
            updatedColumns: Int32? = nil,
            updatedData: Google.Sheets.ValueRange? = nil,
            updatedRange: String? = nil,
            updatedRows: Int32? = nil
        ) {
            self.dataFilter = dataFilter
            self.updatedCells = updatedCells
            self.updatedColumns = updatedColumns
            self.updatedData = updatedData
            self.updatedRange = updatedRange
            self.updatedRows = updatedRows
        }
    }
}
