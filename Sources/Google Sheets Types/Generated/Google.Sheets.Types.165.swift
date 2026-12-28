import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteDuplicatesResponse: Hashable, Sendable, JSON.Coded {
        @Named("duplicatesRemovedCount")
        public var duplicatesRemovedCount: Int32?

        public init(duplicatesRemovedCount: Int32? = nil) {
            self.duplicatesRemovedCount = duplicatesRemovedCount
        }
    }
}
