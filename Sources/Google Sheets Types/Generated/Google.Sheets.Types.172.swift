import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateConditionalFormatRuleResponse: Hashable, Sendable, JSON.Coded {
        @Named("newIndex")
        public var newIndex: Int32?
        @Named("newRule")
        public var newRule: Google.Sheets.ConditionalFormatRule?
        @Named("oldIndex")
        public var oldIndex: Int32?
        @Named("oldRule")
        public var oldRule: Google.Sheets.ConditionalFormatRule?

        @inline(never)
        public init(newIndex: Int32? = nil, newRule: Google.Sheets.ConditionalFormatRule? = nil, oldIndex: Int32? = nil, oldRule: Google.Sheets.ConditionalFormatRule? = nil) {
            self.newIndex = newIndex
            self.newRule = newRule
            self.oldIndex = oldIndex
            self.oldRule = oldRule
        }
    }
}
