public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteConditionalFormatRuleResponse: Hashable, Sendable, JSON.Coded {
        public var rule: Google.Sheets.ConditionalFormatRule?

        @inline(never)
        public init(rule: Google.Sheets.ConditionalFormatRule? = nil) {
            self.rule = rule
        }
    }
}
