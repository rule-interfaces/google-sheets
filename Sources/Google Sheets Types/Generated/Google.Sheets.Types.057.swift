import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteCommentRequest: Hashable, Sendable, JSON.Coded {
        @Named("commentId")
        public var commentId: String?

        public init(commentId: String? = nil) {
            self.commentId = commentId
        }
    }
}
