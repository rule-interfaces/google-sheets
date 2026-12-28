import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchGetValuesByDataFilterResponse: Hashable, Sendable, JSON.Coded {
        @Named("spreadsheetId")
        public var spreadsheetId: String?
        @Named("valueRanges")
        public var valueRanges: [Google.Sheets.MatchedValueRange]?

        public init(spreadsheetId: String? = nil, valueRanges: [Google.Sheets.MatchedValueRange]? = nil) {
            self.spreadsheetId = spreadsheetId
            self.valueRanges = valueRanges
        }
    }
}
