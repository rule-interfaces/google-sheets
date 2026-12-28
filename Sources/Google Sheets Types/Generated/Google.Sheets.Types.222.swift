public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableColumnDataValidationRule: Hashable, Sendable, JSON.Coded {
        public var condition: Google.Sheets.BooleanCondition?

        public init(condition: Google.Sheets.BooleanCondition? = nil) {
            self.condition = condition
        }
    }
}
