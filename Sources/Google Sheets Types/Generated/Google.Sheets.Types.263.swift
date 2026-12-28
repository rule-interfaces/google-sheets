public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManualRule: Hashable, Sendable, JSON.Coded {
        public var groups: [Google.Sheets.ManualRuleGroup]?

        public init(groups: [Google.Sheets.ManualRuleGroup]? = nil) {
            self.groups = groups
        }
    }
}
