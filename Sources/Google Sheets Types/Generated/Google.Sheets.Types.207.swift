import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataSourceChartProperties: Hashable, Sendable, JSON.Coded {
        @Named("dataExecutionStatus")
        public var dataExecutionStatus: Google.Sheets.DataExecutionStatus?
        @Named("dataSourceId")
        public var dataSourceId: String?

        public init(dataExecutionStatus: Google.Sheets.DataExecutionStatus? = nil, dataSourceId: String? = nil) {
            self.dataExecutionStatus = dataExecutionStatus
            self.dataSourceId = dataSourceId
        }
    }
}
