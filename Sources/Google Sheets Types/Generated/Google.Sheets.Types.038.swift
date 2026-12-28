public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddConditionalFormatRuleRequest: Hashable, Sendable, JSON.Coded {
        public var index: Int32?
        public var rule: Google.Sheets.ConditionalFormatRule?

        @inline(never)
        public init(index: Int32? = nil, rule: Google.Sheets.ConditionalFormatRule? = nil) {
            self.index = index
            self.rule = rule
        }
    }
}
