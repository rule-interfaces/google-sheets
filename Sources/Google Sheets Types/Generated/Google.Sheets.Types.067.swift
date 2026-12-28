import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteNamedRangeRequest: Hashable, Sendable, JSON.Coded {
        @Named("namedRangeId")
        public var namedRangeId: String?

        public init(namedRangeId: String? = nil) {
            self.namedRangeId = namedRangeId
        }
    }
}
