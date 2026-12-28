import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsertCommentResponse: Hashable, Sendable, JSON.Coded {
        @Named("commentThread")
        public var commentThread: Google.Sheets.CommentThread?

        public init(commentThread: Google.Sheets.CommentThread? = nil) {
            self.commentThread = commentThread
        }
    }
}
