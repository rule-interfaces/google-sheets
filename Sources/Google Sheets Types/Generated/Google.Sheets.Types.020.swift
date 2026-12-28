import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataSource: Hashable, Sendable, JSON.Coded {
        @Named("calculatedColumns")
        public var calculatedColumns: [Google.Sheets.DataSourceColumn]?
        @Named("dataSourceId")
        public var dataSourceId: String?
        @Named("sheetId")
        public var sheetId: Int32?
        public var spec: Google.Sheets.DataSourceSpec?

        public init(calculatedColumns: [Google.Sheets.DataSourceColumn]? = nil, dataSourceId: String? = nil, sheetId: Int32? = nil, spec: Google.Sheets.DataSourceSpec? = nil) {
            self.calculatedColumns = calculatedColumns
            self.dataSourceId = dataSourceId
            self.sheetId = sheetId
            self.spec = spec
        }
    }
}
