public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateDimensionPropertiesRequest: Hashable, Sendable, JSON.Coded {
        @Named("dataSourceSheetRange")
        public var dataSourceSheetRange: Google.Sheets.DataSourceSheetDimensionRange?
        public var fields: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var properties: Google.Sheets.DimensionProperties?
        public var range: Google.Sheets.DimensionRange?

        public init(
            dataSourceSheetRange: Google.Sheets.DataSourceSheetDimensionRange? = nil,
            fields: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
            properties: Google.Sheets.DimensionProperties? = nil,
            range: Google.Sheets.DimensionRange? = nil
        ) {
            self.dataSourceSheetRange = dataSourceSheetRange
            self.fields = fields
            self.properties = properties
            self.range = range
        }
    }
}
