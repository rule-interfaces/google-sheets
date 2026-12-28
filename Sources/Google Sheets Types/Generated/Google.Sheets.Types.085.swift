import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetDataValidationRequest: Hashable, Sendable, JSON.Coded {
        @Named("filteredRowsIncluded")
        public var filteredRowsIncluded: Bool?
        public var range: Google.Sheets.GridRange?
        public var rule: Google.Sheets.DataValidationRule?

        public init(filteredRowsIncluded: Bool? = nil, range: Google.Sheets.GridRange? = nil, rule: Google.Sheets.DataValidationRule? = nil) {
            self.filteredRowsIncluded = filteredRowsIncluded
            self.range = range
            self.rule = rule
        }
    }
}
