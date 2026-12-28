public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSlicerSpecRequest: Hashable, Sendable, JSON.Coded {
        public var fields: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        @Named("slicerId")
        public var slicerId: Int32?
        public var spec: Google.Sheets.SlicerSpec?

        @inline(never)
        public init(fields: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, slicerId: Int32? = nil, spec: Google.Sheets.SlicerSpec? = nil) {
            self.fields = fields
            self.slicerId = slicerId
            self.spec = spec
        }
    }
}
