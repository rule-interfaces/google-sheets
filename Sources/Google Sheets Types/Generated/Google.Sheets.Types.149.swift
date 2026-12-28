import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddBandingResponse: Hashable, Sendable, JSON.Coded {
        @Named("bandedRange")
        public var bandedRange: Google.Sheets.BandedRange?

        @inline(never)
        public init(bandedRange: Google.Sheets.BandedRange? = nil) {
            self.bandedRange = bandedRange
        }
    }
}
