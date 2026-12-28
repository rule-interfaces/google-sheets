import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MoveDimensionRequest: Hashable, Sendable, JSON.Coded {
        @Named("destinationIndex")
        public var destinationIndex: Int32?
        public var source: Google.Sheets.DimensionRange?

        public init(destinationIndex: Int32? = nil, source: Google.Sheets.DimensionRange? = nil) {
            self.destinationIndex = destinationIndex
            self.source = source
        }
    }
}
