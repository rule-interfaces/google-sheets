import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManualRuleGroup: Hashable, Sendable, JSON.Coded {
        @Named("groupName")
        public var groupName: Google.Sheets.ExtendedValue?
        public var items: [Google.Sheets.ExtendedValue]?

        public init(groupName: Google.Sheets.ExtendedValue? = nil, items: [Google.Sheets.ExtendedValue]? = nil) {
            self.groupName = groupName
            self.items = items
        }
    }
}
