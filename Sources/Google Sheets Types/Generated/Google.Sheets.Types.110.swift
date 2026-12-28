public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Post: Hashable, Sendable, JSON.Coded {
        @Named("assigneeEmail")
        public var assigneeEmail: String?
        public var author: Google.Sheets.PostAuthor?
        @Named("commentAction")
        public var commentAction: Google.Sheets.Post.CommentAction?
        public var content: String?
        @Named("contentHtml")
        public var contentHtml: String?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deleted: Bool?
        @Named("fromCopiedSpreadsheet")
        public var fromCopiedSpreadsheet: Bool?
        @Named("fromImportedSpreadsheet")
        public var fromImportedSpreadsheet: Bool?
        @Named("postId")
        public var postId: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            assigneeEmail: String? = nil,
            author: Google.Sheets.PostAuthor? = nil,
            commentAction: Google.Sheets.Post.CommentAction? = nil,
            content: String? = nil,
            contentHtml: String? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deleted: Bool? = nil,
            fromCopiedSpreadsheet: Bool? = nil,
            fromImportedSpreadsheet: Bool? = nil,
            postId: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.assigneeEmail = assigneeEmail
            self.author = author
            self.commentAction = commentAction
            self.content = content
            self.contentHtml = contentHtml
            self.createTime = createTime
            self.deleted = deleted
            self.fromCopiedSpreadsheet = fromCopiedSpreadsheet
            self.fromImportedSpreadsheet = fromImportedSpreadsheet
            self.postId = postId
            self.updateTime = updateTime
        }
    }
}

extension Google.Sheets.Post.CommentAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMMENT_ACTION_TYPE_UNSPECIFIED": .commentActionTypeUnspecified
            case "NO_COMMENT_ACTION_CHANGE": .noCommentActionChange
            case "RESOLVE": .resolve
            case "REOPEN": .reopen
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .commentActionTypeUnspecified: "COMMENT_ACTION_TYPE_UNSPECIFIED"
        case .noCommentActionChange: "NO_COMMENT_ACTION_CHANGE"
        case .resolve: "RESOLVE"
        case .reopen: "REOPEN"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.Post {
    public enum CommentAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commentActionTypeUnspecified
        case noCommentActionChange
        case resolve
        case reopen
        case other(String)
    }
}
