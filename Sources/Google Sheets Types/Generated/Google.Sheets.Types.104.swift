public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateProtectedRangeRequest: Hashable, Sendable, JSON.Coded {
        public var fields: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        @Named("protectedRange")
        public var protectedRange: Google.Sheets.ProtectedRange?

        public init(fields: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, protectedRange: Google.Sheets.ProtectedRange? = nil) {
            self.fields = fields
            self.protectedRange = protectedRange
        }
    }
}
