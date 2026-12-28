public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBandingRequest: Hashable, Sendable, JSON.Coded {
        @Named("bandedRange")
        public var bandedRange: Google.Sheets.BandedRange?
        public var fields: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?

        @inline(never)
        public init(bandedRange: Google.Sheets.BandedRange? = nil, fields: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil) {
            self.bandedRange = bandedRange
            self.fields = fields
        }
    }
}
