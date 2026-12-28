public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateNamedRangeRequest: Hashable, Sendable, JSON.Coded {
        public var fields: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        @Named("namedRange")
        public var namedRange: Google.Sheets.NamedRange?

        public init(fields: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, namedRange: Google.Sheets.NamedRange? = nil) {
            self.fields = fields
            self.namedRange = namedRange
        }
    }
}
