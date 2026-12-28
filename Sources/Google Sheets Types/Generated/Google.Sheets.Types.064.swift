import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteDuplicatesRequest: Hashable, Sendable, JSON.Coded {
        @Named("comparisonColumns")
        public var comparisonColumns: [Google.Sheets.DimensionRange]?
        public var range: Google.Sheets.GridRange?

        public init(comparisonColumns: [Google.Sheets.DimensionRange]? = nil, range: Google.Sheets.GridRange? = nil) {
            self.comparisonColumns = comparisonColumns
            self.range = range
        }
    }
}
