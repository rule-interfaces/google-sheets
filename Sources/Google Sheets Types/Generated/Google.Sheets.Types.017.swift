import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchUpdateSpreadsheetResponse: Hashable, Sendable, JSON.Coded {
        @Named("commentUpdateState")
        public var commentUpdateState: Google.Sheets.BatchUpdateSpreadsheetResponse.CommentUpdateState?
        public var replies: [Google.Sheets.Response]?
        @Named("spreadsheetId")
        public var spreadsheetId: String?
        @Named("updatedSpreadsheet")
        public var updatedSpreadsheet: Google.Sheets.Spreadsheet?

        @inline(never)
        public init(
            commentUpdateState: Google.Sheets.BatchUpdateSpreadsheetResponse.CommentUpdateState? = nil,
            replies: [Google.Sheets.Response]? = nil,
            spreadsheetId: String? = nil,
            updatedSpreadsheet: Google.Sheets.Spreadsheet? = nil
        ) {
            self.commentUpdateState = commentUpdateState
            self.replies = replies
            self.spreadsheetId = spreadsheetId
            self.updatedSpreadsheet = updatedSpreadsheet
        }
    }
}

extension Google.Sheets.BatchUpdateSpreadsheetResponse.CommentUpdateState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMMENT_UPDATE_STATE_UNSPECIFIED": .commentUpdateStateUnspecified
            case "NO_UPDATES_REQUESTED": .noUpdatesRequested
            case "ALL_SAVED": .allSaved
            case "ALL_FAILED_UNKNOWN_REASON": .allFailedUnknownReason
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .commentUpdateStateUnspecified: "COMMENT_UPDATE_STATE_UNSPECIFIED"
        case .noUpdatesRequested: "NO_UPDATES_REQUESTED"
        case .allSaved: "ALL_SAVED"
        case .allFailedUnknownReason: "ALL_FAILED_UNKNOWN_REASON"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.BatchUpdateSpreadsheetResponse {
    public enum CommentUpdateState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commentUpdateStateUnspecified
        case noUpdatesRequested
        case allSaved
        case allFailedUnknownReason
        case other(String)
    }
}
