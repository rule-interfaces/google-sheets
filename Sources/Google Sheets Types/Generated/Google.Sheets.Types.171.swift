import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrimWhitespaceResponse: Hashable, Sendable, JSON.Coded {
        @Named("cellsChangedCount")
        public var cellsChangedCount: Int32?

        public init(cellsChangedCount: Int32? = nil) {
            self.cellsChangedCount = cellsChangedCount
        }
    }
}
