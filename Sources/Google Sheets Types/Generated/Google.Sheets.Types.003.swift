import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchDeveloperMetadataResponse: Hashable, Sendable, JSON.Coded {
        @Named("matchedDeveloperMetadata")
        public var matchedDeveloperMetadata: [Google.Sheets.MatchedDeveloperMetadata]?

        public init(matchedDeveloperMetadata: [Google.Sheets.MatchedDeveloperMetadata]? = nil) {
            self.matchedDeveloperMetadata = matchedDeveloperMetadata
        }
    }
}
