import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommentAnchor: Hashable, Sendable, JSON.Coded {
        @Named("anchorId")
        public var anchorId: String?
        public var range: Google.Sheets.GridRange?

        public init(anchorId: String? = nil, range: Google.Sheets.GridRange? = nil) {
            self.anchorId = anchorId
            self.range = range
        }
    }
}
