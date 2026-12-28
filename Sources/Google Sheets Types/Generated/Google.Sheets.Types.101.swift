public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateEmbeddedObjectPositionRequest: Hashable, Sendable, JSON.Coded {
        public var fields: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        @Named("newPosition")
        public var newPosition: Google.Sheets.EmbeddedObjectPosition?
        @Named("objectId")
        public var objectId: Int32?

        public init(fields: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, newPosition: Google.Sheets.EmbeddedObjectPosition? = nil, objectId: Int32? = nil) {
            self.fields = fields
            self.newPosition = newPosition
            self.objectId = objectId
        }
    }
}
