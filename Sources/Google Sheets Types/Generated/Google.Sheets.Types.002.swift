import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataFilter: Hashable, Sendable, JSON.Coded {
        @Named("a1Range")
        public var a1Range: String?
        @Named("developerMetadataLookup")
        public var developerMetadataLookup: Google.Sheets.DeveloperMetadataLookup?
        @Named("gridRange")
        public var gridRange: Google.Sheets.GridRange?

        public init(a1Range: String? = nil, developerMetadataLookup: Google.Sheets.DeveloperMetadataLookup? = nil, gridRange: Google.Sheets.GridRange? = nil) {
            self.a1Range = a1Range
            self.developerMetadataLookup = developerMetadataLookup
            self.gridRange = gridRange
        }
    }
}
