import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MatchedValueRange: Hashable, Sendable, JSON.Coded {
        @Named("dataFilters")
        public var dataFilters: [Google.Sheets.DataFilter]?
        @Named("valueRange")
        public var valueRange: Google.Sheets.ValueRange?

        public init(dataFilters: [Google.Sheets.DataFilter]? = nil, valueRange: Google.Sheets.ValueRange? = nil) {
            self.dataFilters = dataFilters
            self.valueRange = valueRange
        }
    }
}
