import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Spreadsheet: Hashable, Sendable, JSON.Coded {
        public var comments: [Google.Sheets.CommentThread]?
        @Named("commentsViewMode")
        public var commentsViewMode: Google.Sheets.Spreadsheet.CommentsViewMode?
        @Named("dataSourceSchedules")
        public var dataSourceSchedules: [Google.Sheets.DataSourceRefreshSchedule]?
        @Named("dataSources")
        public var dataSources: [Google.Sheets.DataSource]?
        @Named("developerMetadata")
        public var developerMetadata: [Google.Sheets.DeveloperMetadata]?
        @Named("namedRanges")
        public var namedRanges: [Google.Sheets.NamedRange]?
        public var properties: Google.Sheets.SpreadsheetProperties?
        public var sheets: [Google.Sheets.Sheet]?
        @Named("spreadsheetId")
        public var spreadsheetId: String?
        @Named("spreadsheetUrl")
        public var spreadsheetUrl: String?

        @inline(never)
        public init(
            comments: [Google.Sheets.CommentThread]? = nil,
            commentsViewMode: Google.Sheets.Spreadsheet.CommentsViewMode? = nil,
            dataSourceSchedules: [Google.Sheets.DataSourceRefreshSchedule]? = nil,
            dataSources: [Google.Sheets.DataSource]? = nil,
            developerMetadata: [Google.Sheets.DeveloperMetadata]? = nil,
            namedRanges: [Google.Sheets.NamedRange]? = nil,
            properties: Google.Sheets.SpreadsheetProperties? = nil,
            sheets: [Google.Sheets.Sheet]? = nil,
            spreadsheetId: String? = nil,
            spreadsheetUrl: String? = nil
        ) {
            self.comments = comments
            self.commentsViewMode = commentsViewMode
            self.dataSourceSchedules = dataSourceSchedules
            self.dataSources = dataSources
            self.developerMetadata = developerMetadata
            self.namedRanges = namedRanges
            self.properties = properties
            self.sheets = sheets
            self.spreadsheetId = spreadsheetId
            self.spreadsheetUrl = spreadsheetUrl
        }
    }
}

extension Google.Sheets.Spreadsheet.CommentsViewMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMMENTS_VIEW_MODE_UNSPECIFIED": .commentsViewModeUnspecified
            case "COMMENTS_VIEW_MODE_DEFAULT_FOR_CURRENT_ACCESS": .commentsViewModeDefaultForCurrentAccess
            case "COMMENTS_VIEW_MODE_OMITTED": .commentsViewModeOmitted
            case "COMMENTS_VIEW_MODE_INCLUDED": .commentsViewModeIncluded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .commentsViewModeUnspecified: "COMMENTS_VIEW_MODE_UNSPECIFIED"
        case .commentsViewModeDefaultForCurrentAccess: "COMMENTS_VIEW_MODE_DEFAULT_FOR_CURRENT_ACCESS"
        case .commentsViewModeOmitted: "COMMENTS_VIEW_MODE_OMITTED"
        case .commentsViewModeIncluded: "COMMENTS_VIEW_MODE_INCLUDED"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.Spreadsheet {
    public enum CommentsViewMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commentsViewModeUnspecified
        case commentsViewModeDefaultForCurrentAccess
        case commentsViewModeOmitted
        case commentsViewModeIncluded
        case other(String)
    }
}
