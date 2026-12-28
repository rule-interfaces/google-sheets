public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RowData: Hashable, Sendable, JSON.Coded {
        public var values: [Google.Sheets.CellData]?

        public init(values: [Google.Sheets.CellData]? = nil) {
            self.values = values
        }
    }
}
