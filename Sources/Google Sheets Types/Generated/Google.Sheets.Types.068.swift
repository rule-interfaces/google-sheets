import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteProtectedRangeRequest: Hashable, Sendable, JSON.Coded {
        @Named("protectedRangeId")
        public var protectedRangeId: Int32?

        public init(protectedRangeId: Int32? = nil) {
            self.protectedRangeId = protectedRangeId
        }
    }
}
