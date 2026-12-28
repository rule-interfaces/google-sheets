import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateConditionalFormatRuleRequest: Hashable, Sendable, JSON.Coded {
        public var index: Int32?
        @Named("newIndex")
        public var newIndex: Int32?
        public var rule: Google.Sheets.ConditionalFormatRule?
        @Named("sheetId")
        public var sheetId: Int32?

        @inline(never)
        public init(index: Int32? = nil, newIndex: Int32? = nil, rule: Google.Sheets.ConditionalFormatRule? = nil, sheetId: Int32? = nil) {
            self.index = index
            self.newIndex = newIndex
            self.rule = rule
            self.sheetId = sheetId
        }
    }
}
