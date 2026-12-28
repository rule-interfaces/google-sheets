public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BooleanRule: Hashable, Sendable, JSON.Coded {
        public var condition: Google.Sheets.BooleanCondition?
        public var format: Google.Sheets.CellFormat?

        @inline(never)
        public init(condition: Google.Sheets.BooleanCondition? = nil, format: Google.Sheets.CellFormat? = nil) {
            self.condition = condition
            self.format = format
        }
    }
}
