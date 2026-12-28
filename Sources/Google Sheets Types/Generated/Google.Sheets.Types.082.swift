import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefreshDataSourceRequest: Hashable, Sendable, JSON.Coded {
        @Named("dataSourceId")
        public var dataSourceId: String?
        public var force: Bool?
        @Named("isAll")
        public var isAll: Bool?
        public var references: Google.Sheets.DataSourceObjectReferences?

        public init(dataSourceId: String? = nil, force: Bool? = nil, isAll: Bool? = nil, references: Google.Sheets.DataSourceObjectReferences? = nil) {
            self.dataSourceId = dataSourceId
            self.force = force
            self.isAll = isAll
            self.references = references
        }
    }
}
