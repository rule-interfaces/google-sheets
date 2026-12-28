public import Coder
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateFilterViewRequest: Hashable, Sendable, JSON.Coded {
        public var fields: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var filter: Google.Sheets.FilterView?

        public init(fields: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, filter: Google.Sheets.FilterView? = nil) {
            self.fields = fields
            self.filter = filter
        }
    }
}
