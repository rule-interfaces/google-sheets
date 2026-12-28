import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataSourceSpec: Hashable, Sendable, JSON.Coded {
        @Named("bigQuery")
        public var bigQuery: Google.Sheets.BigQueryDataSourceSpec?
        public var looker: Google.Sheets.LookerDataSourceSpec?
        public var parameters: [Google.Sheets.DataSourceParameter]?

        public init(bigQuery: Google.Sheets.BigQueryDataSourceSpec? = nil, looker: Google.Sheets.LookerDataSourceSpec? = nil, parameters: [Google.Sheets.DataSourceParameter]? = nil) {
            self.bigQuery = bigQuery
            self.looker = looker
            self.parameters = parameters
        }
    }
}
