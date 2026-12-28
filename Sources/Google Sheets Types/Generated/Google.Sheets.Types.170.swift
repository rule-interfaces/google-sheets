public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefreshDataSourceResponse: Hashable, Sendable, JSON.Coded {
        public var statuses: [Google.Sheets.RefreshDataSourceObjectExecutionStatus]?

        public init(statuses: [Google.Sheets.RefreshDataSourceObjectExecutionStatus]? = nil) {
            self.statuses = statuses
        }
    }
}
