import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataSourceSheetProperties: Hashable, Sendable, JSON.Coded {
        public var columns: [Google.Sheets.DataSourceColumn]?
        @Named("dataExecutionStatus")
        public var dataExecutionStatus: Google.Sheets.DataExecutionStatus?
        @Named("dataSourceId")
        public var dataSourceId: String?

        public init(columns: [Google.Sheets.DataSourceColumn]? = nil, dataExecutionStatus: Google.Sheets.DataExecutionStatus? = nil, dataSourceId: String? = nil) {
            self.columns = columns
            self.dataExecutionStatus = dataExecutionStatus
            self.dataSourceId = dataSourceId
        }
    }
}
