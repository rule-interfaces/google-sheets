public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteDimensionGroupRequest: Hashable, Sendable, JSON.Coded {
        public var range: Google.Sheets.DimensionRange?

        public init(range: Google.Sheets.DimensionRange? = nil) {
            self.range = range
        }
    }
}
