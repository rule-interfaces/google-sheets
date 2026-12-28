public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateDataSourceRequest: Hashable, Sendable, JSON.Coded {
        @Named("dataSource")
        public var dataSource: Google.Sheets.DataSource?
        public var fields: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?

        public init(dataSource: Google.Sheets.DataSource? = nil, fields: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil) {
            self.dataSource = dataSource
            self.fields = fields
        }
    }
}
