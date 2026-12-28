public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateDeveloperMetadataRequest: Hashable, Sendable, JSON.Coded {
        @Named("dataFilters")
        public var dataFilters: [Google.Sheets.DataFilter]?
        @Named("developerMetadata")
        public var developerMetadata: Google.Sheets.DeveloperMetadata?
        public var fields: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?

        public init(dataFilters: [Google.Sheets.DataFilter]? = nil, developerMetadata: Google.Sheets.DeveloperMetadata? = nil, fields: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil) {
            self.dataFilters = dataFilters
            self.developerMetadata = developerMetadata
            self.fields = fields
        }
    }
}
