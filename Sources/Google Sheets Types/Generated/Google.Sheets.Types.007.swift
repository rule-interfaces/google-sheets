import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchClearValuesByDataFilterResponse: Hashable, Sendable, JSON.Coded {
        @Named("clearedRanges")
        public var clearedRanges: [String]?
        @Named("spreadsheetId")
        public var spreadsheetId: String?

        public init(clearedRanges: [String]? = nil, spreadsheetId: String? = nil) {
            self.clearedRanges = clearedRanges
            self.spreadsheetId = spreadsheetId
        }
    }
}
