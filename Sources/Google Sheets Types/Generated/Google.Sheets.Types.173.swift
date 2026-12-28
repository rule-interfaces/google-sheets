import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateDataSourceResponse: Hashable, Sendable, JSON.Coded {
        @Named("dataExecutionStatus")
        public var dataExecutionStatus: Google.Sheets.DataExecutionStatus?
        @Named("dataSource")
        public var dataSource: Google.Sheets.DataSource?

        public init(dataExecutionStatus: Google.Sheets.DataExecutionStatus? = nil, dataSource: Google.Sheets.DataSource? = nil) {
            self.dataExecutionStatus = dataExecutionStatus
            self.dataSource = dataSource
        }
    }
}
