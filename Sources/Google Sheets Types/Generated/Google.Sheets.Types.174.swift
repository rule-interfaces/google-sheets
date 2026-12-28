import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateDeveloperMetadataResponse: Hashable, Sendable, JSON.Coded {
        @Named("developerMetadata")
        public var developerMetadata: [Google.Sheets.DeveloperMetadata]?

        public init(developerMetadata: [Google.Sheets.DeveloperMetadata]? = nil) {
            self.developerMetadata = developerMetadata
        }
    }
}
