import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddProtectedRangeResponse: Hashable, Sendable, JSON.Coded {
        @Named("protectedRange")
        public var protectedRange: Google.Sheets.ProtectedRange?

        public init(protectedRange: Google.Sheets.ProtectedRange? = nil) {
            self.protectedRange = protectedRange
        }
    }
}
