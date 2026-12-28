import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BandedRange: Hashable, Sendable, JSON.Coded {
        @Named("bandedRangeId")
        public var bandedRangeId: Int32?
        @Named("bandedRangeReference")
        public var bandedRangeReference: String?
        @Named("columnProperties")
        public var columnProperties: Google.Sheets.BandingProperties?
        public var range: Google.Sheets.GridRange?
        @Named("rowProperties")
        public var rowProperties: Google.Sheets.BandingProperties?

        @inline(never)
        public init(
            bandedRangeId: Int32? = nil,
            bandedRangeReference: String? = nil,
            columnProperties: Google.Sheets.BandingProperties? = nil,
            range: Google.Sheets.GridRange? = nil,
            rowProperties: Google.Sheets.BandingProperties? = nil
        ) {
            self.bandedRangeId = bandedRangeId
            self.bandedRangeReference = bandedRangeReference
            self.columnProperties = columnProperties
            self.range = range
            self.rowProperties = rowProperties
        }
    }
}
