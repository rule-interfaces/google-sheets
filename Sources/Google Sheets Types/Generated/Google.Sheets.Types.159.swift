public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddTableResponse: Hashable, Sendable, JSON.Coded {
        public var table: Google.Sheets.Table?

        public init(table: Google.Sheets.Table? = nil) {
            self.table = table
        }
    }
}
