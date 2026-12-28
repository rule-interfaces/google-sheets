public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelDataSourceRefreshResponse: Hashable, Sendable, JSON.Coded {
        public var statuses: [Google.Sheets.CancelDataSourceRefreshStatus]?

        public init(statuses: [Google.Sheets.CancelDataSourceRefreshStatus]? = nil) {
            self.statuses = statuses
        }
    }
}
