import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppendValuesResponse: Hashable, Sendable, JSON.Coded {
        @Named("spreadsheetId")
        public var spreadsheetId: String?
        @Named("tableRange")
        public var tableRange: String?
        public var updates: Google.Sheets.UpdateValuesResponse?

        public init(spreadsheetId: String? = nil, tableRange: String? = nil, updates: Google.Sheets.UpdateValuesResponse? = nil) {
            self.spreadsheetId = spreadsheetId
            self.tableRange = tableRange
            self.updates = updates
        }
    }
}
