import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelDataSourceRefreshStatus: Hashable, Sendable, JSON.Coded {
        public var reference: Google.Sheets.DataSourceObjectReference?
        @Named("refreshCancellationStatus")
        public var refreshCancellationStatus: Google.Sheets.RefreshCancellationStatus?

        public init(reference: Google.Sheets.DataSourceObjectReference? = nil, refreshCancellationStatus: Google.Sheets.RefreshCancellationStatus? = nil) {
            self.reference = reference
            self.refreshCancellationStatus = refreshCancellationStatus
        }
    }
}
