import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateValuesResponse: Hashable, Sendable, JSON.Coded {
        @Named("spreadsheetId")
        public var spreadsheetId: String?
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
            spreadsheetId: String? = nil,
            updatedCells: Int32? = nil,
            updatedColumns: Int32? = nil,
            updatedData: Google.Sheets.ValueRange? = nil,
            updatedRange: String? = nil,
            updatedRows: Int32? = nil
        ) {
            self.spreadsheetId = spreadsheetId
            self.updatedCells = updatedCells
            self.updatedColumns = updatedColumns
            self.updatedData = updatedData
            self.updatedRange = updatedRange
            self.updatedRows = updatedRows
        }
    }
}
