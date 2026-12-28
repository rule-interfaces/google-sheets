public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DuplicateFilterViewResponse: Hashable, Sendable, JSON.Coded {
        public var filter: Google.Sheets.FilterView?

        public init(filter: Google.Sheets.FilterView? = nil) {
            self.filter = filter
        }
    }
}
