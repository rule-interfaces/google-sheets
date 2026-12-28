import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteBandingRequest: Hashable, Sendable, JSON.Coded {
        @Named("bandedRangeId")
        public var bandedRangeId: Int32?

        public init(bandedRangeId: Int32? = nil) {
            self.bandedRangeId = bandedRangeId
        }
    }
}
