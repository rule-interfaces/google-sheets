import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchGetValuesResponse: Hashable, Sendable, JSON.Coded {
        @Named("spreadsheetId")
        public var spreadsheetId: String?
        @Named("valueRanges")
        public var valueRanges: [Google.Sheets.ValueRange]?

        public init(spreadsheetId: String? = nil, valueRanges: [Google.Sheets.ValueRange]? = nil) {
            self.spreadsheetId = spreadsheetId
            self.valueRanges = valueRanges
        }
    }
}
