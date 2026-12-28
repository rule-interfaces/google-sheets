public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataSourceObjectReferences: Hashable, Sendable, JSON.Coded {
        public var references: [Google.Sheets.DataSourceObjectReference]?

        public init(references: [Google.Sheets.DataSourceObjectReference]? = nil) {
            self.references = references
        }
    }
}
