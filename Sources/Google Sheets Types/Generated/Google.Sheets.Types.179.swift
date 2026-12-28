import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BigQueryDataSourceSpec: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String?
        @Named("querySpec")
        public var querySpec: Google.Sheets.BigQueryQuerySpec?
        @Named("tableSpec")
        public var tableSpec: Google.Sheets.BigQueryTableSpec?

        public init(projectId: String? = nil, querySpec: Google.Sheets.BigQueryQuerySpec? = nil, tableSpec: Google.Sheets.BigQueryTableSpec? = nil) {
            self.projectId = projectId
            self.querySpec = querySpec
            self.tableSpec = tableSpec
        }
    }
}
