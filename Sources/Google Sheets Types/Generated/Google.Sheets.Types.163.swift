import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteDeveloperMetadataResponse: Hashable, Sendable, JSON.Coded {
        @Named("deletedDeveloperMetadata")
        public var deletedDeveloperMetadata: [Google.Sheets.DeveloperMetadata]?

        public init(deletedDeveloperMetadata: [Google.Sheets.DeveloperMetadata]? = nil) {
            self.deletedDeveloperMetadata = deletedDeveloperMetadata
        }
    }
}
