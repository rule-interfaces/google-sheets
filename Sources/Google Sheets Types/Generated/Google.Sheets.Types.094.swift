import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateCommentPostRequest: Hashable, Sendable, JSON.Coded {
        @Named("commentId")
        public var commentId: String?
        public var content: String?
        @Named("postId")
        public var postId: String?

        public init(commentId: String? = nil, content: String? = nil, postId: String? = nil) {
            self.commentId = commentId
            self.content = content
            self.postId = postId
        }
    }
}
