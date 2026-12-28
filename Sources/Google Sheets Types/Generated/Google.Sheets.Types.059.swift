import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteConditionalFormatRuleRequest: Hashable, Sendable, JSON.Coded {
        public var index: Int32?
        @Named("sheetId")
        public var sheetId: Int32?

        public init(index: Int32? = nil, sheetId: Int32? = nil) {
            self.index = index
            self.sheetId = sheetId
        }
    }
}
