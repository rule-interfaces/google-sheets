public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddCommentReplyResponse: Hashable, Sendable, JSON.Coded {
        public var post: Google.Sheets.Post?

        public init(post: Google.Sheets.Post? = nil) {
            self.post = post
        }
    }
}
