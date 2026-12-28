import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BigQueryTableSpec: Hashable, Sendable, JSON.Coded {
        @Named("datasetId")
        public var datasetId: String?
        @Named("tableId")
        public var tableId: String?
        @Named("tableProjectId")
        public var tableProjectId: String?

        public init(datasetId: String? = nil, tableId: String? = nil, tableProjectId: String? = nil) {
            self.datasetId = datasetId
            self.tableId = tableId
            self.tableProjectId = tableProjectId
        }
    }
}
