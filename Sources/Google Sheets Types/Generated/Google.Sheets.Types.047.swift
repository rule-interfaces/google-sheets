public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppendCellsRequest: Hashable, Sendable, JSON.Coded {
        public var fields: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var rows: [Google.Sheets.RowData]?
        @Named("sheetId")
        public var sheetId: Int32?
        @Named("tableId")
        public var tableId: String?

        public init(fields: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, rows: [Google.Sheets.RowData]? = nil, sheetId: Int32? = nil, tableId: String? = nil) {
            self.fields = fields
            self.rows = rows
            self.sheetId = sheetId
            self.tableId = tableId
        }
    }
}
