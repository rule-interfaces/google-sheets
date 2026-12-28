public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetBasicFilterRequest: Hashable, Sendable, JSON.Coded {
        public var filter: Google.Sheets.BasicFilter?

        public init(filter: Google.Sheets.BasicFilter? = nil) {
            self.filter = filter
        }
    }
}
