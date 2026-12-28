import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DuplicateFilterViewRequest: Hashable, Sendable, JSON.Coded {
        @Named("filterId")
        public var filterId: Int32?

        public init(filterId: Int32? = nil) {
            self.filterId = filterId
        }
    }
}
