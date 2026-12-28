import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClearValuesResponse: Hashable, Sendable, JSON.Coded {
        @Named("clearedRange")
        public var clearedRange: String?
        @Named("spreadsheetId")
        public var spreadsheetId: String?

        public init(clearedRange: String? = nil, spreadsheetId: String? = nil) {
            self.clearedRange = clearedRange
            self.spreadsheetId = spreadsheetId
        }
    }
}
