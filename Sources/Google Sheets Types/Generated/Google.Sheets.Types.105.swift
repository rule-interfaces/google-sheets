public import Coder
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSheetPropertiesRequest: Hashable, Sendable, JSON.Coded {
        public var fields: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var properties: Google.Sheets.SheetProperties?

        public init(fields: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, properties: Google.Sheets.SheetProperties? = nil) {
            self.fields = fields
            self.properties = properties
        }
    }
}
