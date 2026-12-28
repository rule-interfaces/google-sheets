public import Coder
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateTableRequest: Hashable, Sendable, JSON.Coded {
        public var fields: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var table: Google.Sheets.Table?

        public init(fields: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, table: Google.Sheets.Table? = nil) {
            self.fields = fields
            self.table = table
        }
    }
}
