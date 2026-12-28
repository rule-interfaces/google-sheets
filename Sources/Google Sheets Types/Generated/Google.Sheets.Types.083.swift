public import Coder
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepeatCellRequest: Hashable, Sendable, JSON.Coded {
        public var cell: Google.Sheets.Indirect<Google.Sheets.CellData>?
        public var fields: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var range: Google.Sheets.GridRange?

        public init(cell: Google.Sheets.Indirect<Google.Sheets.CellData>? = nil, fields: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, range: Google.Sheets.GridRange? = nil) {
            self.cell = cell
            self.fields = fields
            self.range = range
        }
    }
}
