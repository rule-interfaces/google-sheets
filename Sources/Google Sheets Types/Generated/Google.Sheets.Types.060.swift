import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteDataSourceRequest: Hashable, Sendable, JSON.Coded {
        @Named("dataSourceId")
        public var dataSourceId: String?

        public init(dataSourceId: String? = nil) {
            self.dataSourceId = dataSourceId
        }
    }
}
