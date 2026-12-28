public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateEmbeddedObjectBorderRequest: Hashable, Sendable, JSON.Coded {
        public var border: Google.Sheets.EmbeddedObjectBorder?
        public var fields: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        @Named("objectId")
        public var objectId: Int32?

        public init(border: Google.Sheets.EmbeddedObjectBorder? = nil, fields: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, objectId: Int32? = nil) {
            self.border = border
            self.fields = fields
            self.objectId = objectId
        }
    }
}
