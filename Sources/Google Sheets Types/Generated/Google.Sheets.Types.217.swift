import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefreshDataSourceObjectExecutionStatus: Hashable, Sendable, JSON.Coded {
        @Named("dataExecutionStatus")
        public var dataExecutionStatus: Google.Sheets.DataExecutionStatus?
        public var reference: Google.Sheets.DataSourceObjectReference?

        public init(dataExecutionStatus: Google.Sheets.DataExecutionStatus? = nil, reference: Google.Sheets.DataSourceObjectReference? = nil) {
            self.dataExecutionStatus = dataExecutionStatus
            self.reference = reference
        }
    }
}
