import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsertDimensionRequest: Hashable, Sendable, JSON.Coded {
        @Named("inheritFromBefore")
        public var inheritFromBefore: Bool?
        public var range: Google.Sheets.DimensionRange?

        public init(inheritFromBefore: Bool? = nil, range: Google.Sheets.DimensionRange? = nil) {
            self.inheritFromBefore = inheritFromBefore
            self.range = range
        }
    }
}
