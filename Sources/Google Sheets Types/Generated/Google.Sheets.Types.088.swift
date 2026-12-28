public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrimWhitespaceRequest: Hashable, Sendable, JSON.Coded {
        public var range: Google.Sheets.GridRange?

        public init(range: Google.Sheets.GridRange? = nil) {
            self.range = range
        }
    }
}
