public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PivotGroupValueMetadata: Hashable, Sendable, JSON.Coded {
        public var collapsed: Bool?
        public var value: Google.Sheets.ExtendedValue?

        public init(collapsed: Bool? = nil, value: Google.Sheets.ExtendedValue? = nil) {
            self.collapsed = collapsed
            self.value = value
        }
    }
}
