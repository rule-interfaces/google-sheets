public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateDimensionGroupRequest: Hashable, Sendable, JSON.Coded {
        @Named("dimensionGroup")
        public var dimensionGroup: Google.Sheets.DimensionGroup?
        public var fields: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?

        public init(dimensionGroup: Google.Sheets.DimensionGroup? = nil, fields: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil) {
            self.dimensionGroup = dimensionGroup
            self.fields = fields
        }
    }
}
