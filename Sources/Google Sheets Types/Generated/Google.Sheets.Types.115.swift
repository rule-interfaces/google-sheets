public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataSourceColumn: Hashable, Sendable, JSON.Coded {
        public var formula: String?
        public var reference: Google.Sheets.DataSourceColumnReference?

        public init(formula: String? = nil, reference: Google.Sheets.DataSourceColumnReference? = nil) {
            self.formula = formula
            self.reference = reference
        }
    }
}
