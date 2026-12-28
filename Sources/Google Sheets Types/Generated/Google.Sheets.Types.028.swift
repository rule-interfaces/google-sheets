import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MatchedDeveloperMetadata: Hashable, Sendable, JSON.Coded {
        @Named("dataFilters")
        public var dataFilters: [Google.Sheets.DataFilter]?
        @Named("developerMetadata")
        public var developerMetadata: Google.Sheets.DeveloperMetadata?

        public init(dataFilters: [Google.Sheets.DataFilter]? = nil, developerMetadata: Google.Sheets.DeveloperMetadata? = nil) {
            self.dataFilters = dataFilters
            self.developerMetadata = developerMetadata
        }
    }
}
