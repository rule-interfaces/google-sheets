import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoFillRequest: Hashable, Sendable, JSON.Coded {
        public var range: Google.Sheets.GridRange?
        @Named("sourceAndDestination")
        public var sourceAndDestination: Google.Sheets.SourceAndDestination?
        @Named("useAlternateSeries")
        public var useAlternateSeries: Bool?

        public init(range: Google.Sheets.GridRange? = nil, sourceAndDestination: Google.Sheets.SourceAndDestination? = nil, useAlternateSeries: Bool? = nil) {
            self.range = range
            self.sourceAndDestination = sourceAndDestination
            self.useAlternateSeries = useAlternateSeries
        }
    }
}
