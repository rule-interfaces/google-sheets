import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PivotFilterCriteria: Hashable, Sendable, JSON.Coded {
        public var condition: Google.Sheets.BooleanCondition?
        @Named("visibleByDefault")
        public var visibleByDefault: Bool?
        @Named("visibleValues")
        public var visibleValues: [String]?

        public init(condition: Google.Sheets.BooleanCondition? = nil, visibleByDefault: Bool? = nil, visibleValues: [String]? = nil) {
            self.condition = condition
            self.visibleByDefault = visibleByDefault
            self.visibleValues = visibleValues
        }
    }
}
