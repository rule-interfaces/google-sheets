import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddCommentReplyRequest: Hashable, Sendable, JSON.Coded {
        @Named("commentId")
        public var commentId: String?
        public var post: Google.Sheets.Post?

        public init(commentId: String? = nil, post: Google.Sheets.Post? = nil) {
            self.commentId = commentId
            self.post = post
        }
    }
}
