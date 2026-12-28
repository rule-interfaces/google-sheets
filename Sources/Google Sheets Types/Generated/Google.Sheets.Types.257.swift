public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChartSourceRange: Hashable, Sendable, JSON.Coded {
        public var sources: [Google.Sheets.GridRange]?

        public init(sources: [Google.Sheets.GridRange]? = nil) {
            self.sources = sources
        }
    }
}
