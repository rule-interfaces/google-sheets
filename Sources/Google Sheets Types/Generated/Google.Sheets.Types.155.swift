import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddNamedRangeResponse: Hashable, Sendable, JSON.Coded {
        @Named("namedRange")
        public var namedRange: Google.Sheets.NamedRange?

        public init(namedRange: Google.Sheets.NamedRange? = nil) {
            self.namedRange = namedRange
        }
    }
}
