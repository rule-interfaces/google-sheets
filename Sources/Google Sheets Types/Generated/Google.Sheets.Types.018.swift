import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommentThread: Hashable, Sendable, JSON.Coded {
        @Named("anchorId")
        public var anchorId: String?
        @Named("commentId")
        public var commentId: String?
        @Named("headPost")
        public var headPost: Google.Sheets.Post?
        @Named("plainTextQuote")
        public var plainTextQuote: String?
        public var replies: [Google.Sheets.Post]?
        public var status: Google.Sheets.CommentThread.Status?

        public init(
            anchorId: String? = nil,
            commentId: String? = nil,
            headPost: Google.Sheets.Post? = nil,
            plainTextQuote: String? = nil,
            replies: [Google.Sheets.Post]? = nil,
            status: Google.Sheets.CommentThread.Status? = nil
        ) {
            self.anchorId = anchorId
            self.commentId = commentId
            self.headPost = headPost
            self.plainTextQuote = plainTextQuote
            self.replies = replies
            self.status = status
        }
    }
}

extension Google.Sheets.CommentThread.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATUS_UNSPECIFIED": .statusUnspecified
            case "OPEN": .open
            case "RESOLVED": .resolved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .statusUnspecified: "STATUS_UNSPECIFIED"
        case .open: "OPEN"
        case .resolved: "RESOLVED"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.CommentThread {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case statusUnspecified
        case open
        case resolved
        case other(String)
    }
}
