import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchUpdateValuesByDataFilterResponse: Hashable, Sendable, JSON.Coded {
        public var responses: [Google.Sheets.UpdateValuesByDataFilterResponse]?
        @Named("spreadsheetId")
        public var spreadsheetId: String?
        @Named("totalUpdatedCells")
        public var totalUpdatedCells: Int32?
        @Named("totalUpdatedColumns")
        public var totalUpdatedColumns: Int32?
        @Named("totalUpdatedRows")
        public var totalUpdatedRows: Int32?
        @Named("totalUpdatedSheets")
        public var totalUpdatedSheets: Int32?

        public init(
            responses: [Google.Sheets.UpdateValuesByDataFilterResponse]? = nil,
            spreadsheetId: String? = nil,
            totalUpdatedCells: Int32? = nil,
            totalUpdatedColumns: Int32? = nil,
            totalUpdatedRows: Int32? = nil,
            totalUpdatedSheets: Int32? = nil
        ) {
            self.responses = responses
            self.spreadsheetId = spreadsheetId
            self.totalUpdatedCells = totalUpdatedCells
            self.totalUpdatedColumns = totalUpdatedColumns
            self.totalUpdatedRows = totalUpdatedRows
            self.totalUpdatedSheets = totalUpdatedSheets
        }
    }
}
