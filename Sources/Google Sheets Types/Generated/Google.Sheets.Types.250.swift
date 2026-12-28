import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PivotGroupSortValueBucket: Hashable, Sendable, JSON.Coded {
        public var buckets: [Google.Sheets.ExtendedValue]?
        @Named("valuesIndex")
        public var valuesIndex: Int32?

        public init(buckets: [Google.Sheets.ExtendedValue]? = nil, valuesIndex: Int32? = nil) {
            self.buckets = buckets
            self.valuesIndex = valuesIndex
        }
    }
}
