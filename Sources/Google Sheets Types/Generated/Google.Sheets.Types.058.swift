import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteCommentReplyRequest: Hashable, Sendable, JSON.Coded {
        @Named("commentId")
        public var commentId: String?
        @Named("postId")
        public var postId: String?

        public init(commentId: String? = nil, postId: String? = nil) {
            self.commentId = commentId
            self.postId = postId
        }
    }
}
