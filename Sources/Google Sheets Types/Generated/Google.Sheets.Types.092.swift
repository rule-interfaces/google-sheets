public import Coder
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateCellsRequest: Hashable, Sendable, JSON.Coded {
        public var fields: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var range: Google.Sheets.GridRange?
        public var rows: [Google.Sheets.RowData]?
        public var start: Google.Sheets.GridCoordinate?

        public init(
            fields: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
            range: Google.Sheets.GridRange? = nil,
            rows: [Google.Sheets.RowData]? = nil,
            start: Google.Sheets.GridCoordinate? = nil
        ) {
            self.fields = fields
            self.range = range
            self.rows = rows
            self.start = start
        }
    }
}
