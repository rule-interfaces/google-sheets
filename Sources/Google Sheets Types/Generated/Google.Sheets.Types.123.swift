public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DimensionGroup: Hashable, Sendable, JSON.Coded {
        public var collapsed: Bool?
        public var depth: Int32?
        public var range: Google.Sheets.DimensionRange?

        public init(collapsed: Bool? = nil, depth: Int32? = nil, range: Google.Sheets.DimensionRange? = nil) {
            self.collapsed = collapsed
            self.depth = depth
            self.range = range
        }
    }
}
