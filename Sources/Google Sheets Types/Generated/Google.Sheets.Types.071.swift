import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteTableRequest: Hashable, Sendable, JSON.Coded {
        @Named("tableId")
        public var tableId: String?

        public init(tableId: String? = nil) {
            self.tableId = tableId
        }
    }
}
