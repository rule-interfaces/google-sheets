import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddDataSourceRequest: Hashable, Sendable, JSON.Coded {
        @Named("dataSource")
        public var dataSource: Google.Sheets.DataSource?

        public init(dataSource: Google.Sheets.DataSource? = nil) {
            self.dataSource = dataSource
        }
    }
}
