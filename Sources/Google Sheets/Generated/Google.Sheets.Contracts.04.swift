import Coder_Macros
public import Form
public import Form_Macros
public import Google_Sheets_Types
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleSheetsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Spreadsheets: Spreadsheets.Interface, Sendable {
        public protocol Interface {
            var developerMetadata: GoogleSheetsContracts.API.Spreadsheets.DeveloperMetadata { get }
            var sheets: GoogleSheetsContracts.API.Spreadsheets.Sheets { get }
            var values: GoogleSheetsContracts.API.Spreadsheets.Values { get }
            func batchUpdate(
                spreadsheetId: String,
                _ query: GoogleSheetsContracts.API.Spreadsheets.Request.BatchUpdateQuery,
                _ request: GoogleSheetsContracts.API.Spreadsheets.Request.BatchUpdate
            ) async throws(Google.Sheets.Failure) -> Google.Sheets.BatchUpdateSpreadsheetResponse
            func getByDataFilter(
                spreadsheetId: String,
                _ query: GoogleSheetsContracts.API.Spreadsheets.Request.GetByDataFilterQuery,
                _ request: GoogleSheetsContracts.API.Spreadsheets.Request.GetByDataFilter
            ) async throws(Google.Sheets.Failure) -> Google.Sheets.Spreadsheet
            func create(
                _ query: GoogleSheetsContracts.API.Spreadsheets.Request.CreateQuery,
                _ request: GoogleSheetsContracts.API.Spreadsheets.Request.Create
            ) async throws(Google.Sheets.Failure) -> Google.Sheets.Spreadsheet
            func get(spreadsheetId: String, _ query: GoogleSheetsContracts.API.Spreadsheets.Request.GetQuery) async throws(Google.Sheets.Failure) -> Google.Sheets.Spreadsheet
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets: HTTP.Interface {}

extension GoogleSheetsContracts.API.Spreadsheets.BatchUpdate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v4/spreadsheets"
        HTTP.Segment.Value<String>(ending: ":batchUpdate")
        HTTP.Query.form(GoogleSheetsContracts.API.Spreadsheets.Request.BatchUpdateQuery.self)
        HTTP.Body.json(GoogleSheetsContracts.API.Spreadsheets.Request.BatchUpdate.self)
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v4/spreadsheets"
        HTTP.Query.form(GoogleSheetsContracts.API.Spreadsheets.Request.CreateQuery.self)
        HTTP.Body.json(GoogleSheetsContracts.API.Spreadsheets.Request.Create.self)
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v4/spreadsheets"
        \.spreadsheetId
        HTTP.Query.form(GoogleSheetsContracts.API.Spreadsheets.Request.GetQuery.self)
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.GetByDataFilter: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v4/spreadsheets"
        HTTP.Segment.Value<String>(ending: ":getByDataFilter")
        HTTP.Query.form(GoogleSheetsContracts.API.Spreadsheets.Request.GetByDataFilterQuery.self)
        HTTP.Body.json(GoogleSheetsContracts.API.Spreadsheets.Request.GetByDataFilter.self)
    }
}

extension GoogleSheetsContracts.API.Spreadsheets {
    public enum Request {}
}

extension GoogleSheetsContracts.API.Spreadsheets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct BatchUpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchUpdate: Hashable, Sendable, JSON.Coded {
        @Named("commentsViewMode")
        public var commentsViewMode: GoogleSheetsContracts.API.Spreadsheets.Request.BatchUpdate.CommentsViewMode?
        @Named("includeSpreadsheetInResponse")
        public var includeSpreadsheetInResponse: Bool?
        public var requests: [Google.Sheets.Request]?
        @Named("responseIncludeGridData")
        public var responseIncludeGridData: Bool?
        @Named("responseRanges")
        public var responseRanges: [String]?

        public init(
            commentsViewMode: GoogleSheetsContracts.API.Spreadsheets.Request.BatchUpdate.CommentsViewMode? = nil,
            includeSpreadsheetInResponse: Bool? = nil,
            requests: [Google.Sheets.Request]? = nil,
            responseIncludeGridData: Bool? = nil,
            responseRanges: [String]? = nil
        ) {
            self.commentsViewMode = commentsViewMode
            self.includeSpreadsheetInResponse = includeSpreadsheetInResponse
            self.requests = requests
            self.responseIncludeGridData = responseIncludeGridData
            self.responseRanges = responseRanges
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var comments: [Google.Sheets.CommentThread]?
        @Named("commentsViewMode")
        public var commentsViewMode: GoogleSheetsContracts.API.Spreadsheets.Request.Create.CommentsViewMode?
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
            commentsViewMode: GoogleSheetsContracts.API.Spreadsheets.Request.Create.CommentsViewMode? = nil,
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

extension GoogleSheetsContracts.API.Spreadsheets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("commentsViewMode")
        public var commentsViewMode: GoogleSheetsContracts.API.Spreadsheets.Request.GetQuery.CommentsViewMode?
        @Named("excludeTablesInBandedRanges")
        public var excludeTablesInBandedRanges: Bool?
        @Named("includeGridData")
        public var includeGridData: Bool?
        public var ranges: [String]?
        public var fields: String?

        public init(
            commentsViewMode: GoogleSheetsContracts.API.Spreadsheets.Request.GetQuery.CommentsViewMode? = nil,
            excludeTablesInBandedRanges: Bool? = nil,
            includeGridData: Bool? = nil,
            ranges: [String]? = nil,
            fields: String? = nil
        ) {
            self.commentsViewMode = commentsViewMode
            self.excludeTablesInBandedRanges = excludeTablesInBandedRanges
            self.includeGridData = includeGridData
            self.ranges = ranges
            self.fields = fields
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetByDataFilterQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetByDataFilter: Hashable, Sendable, JSON.Coded {
        @Named("commentsViewMode")
        public var commentsViewMode: GoogleSheetsContracts.API.Spreadsheets.Request.GetByDataFilter.CommentsViewMode?
        @Named("dataFilters")
        public var dataFilters: [Google.Sheets.DataFilter]?
        @Named("excludeTablesInBandedRanges")
        public var excludeTablesInBandedRanges: Bool?
        @Named("includeGridData")
        public var includeGridData: Bool?

        public init(
            commentsViewMode: GoogleSheetsContracts.API.Spreadsheets.Request.GetByDataFilter.CommentsViewMode? = nil,
            dataFilters: [Google.Sheets.DataFilter]? = nil,
            excludeTablesInBandedRanges: Bool? = nil,
            includeGridData: Bool? = nil
        ) {
            self.commentsViewMode = commentsViewMode
            self.dataFilters = dataFilters
            self.excludeTablesInBandedRanges = excludeTablesInBandedRanges
            self.includeGridData = includeGridData
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Request.BatchUpdate.CommentsViewMode {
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

extension GoogleSheetsContracts.API.Spreadsheets.Request.BatchUpdate {
    public enum CommentsViewMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commentsViewModeUnspecified
        case commentsViewModeDefaultForCurrentAccess
        case commentsViewModeOmitted
        case commentsViewModeIncluded
        case other(String)
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Request.Create.CommentsViewMode {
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

extension GoogleSheetsContracts.API.Spreadsheets.Request.Create {
    public enum CommentsViewMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commentsViewModeUnspecified
        case commentsViewModeDefaultForCurrentAccess
        case commentsViewModeOmitted
        case commentsViewModeIncluded
        case other(String)
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Request.GetQuery.CommentsViewMode {
    public var description: String { rawValue }
}

extension GoogleSheetsContracts.API.Spreadsheets.Request.GetQuery {
    public enum CommentsViewMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case commentsViewModeUnspecified = "COMMENTS_VIEW_MODE_UNSPECIFIED"
        case commentsViewModeDefaultForCurrentAccess = "COMMENTS_VIEW_MODE_DEFAULT_FOR_CURRENT_ACCESS"
        case commentsViewModeOmitted = "COMMENTS_VIEW_MODE_OMITTED"
        case commentsViewModeIncluded = "COMMENTS_VIEW_MODE_INCLUDED"
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Request.GetByDataFilter.CommentsViewMode {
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

extension GoogleSheetsContracts.API.Spreadsheets.Request.GetByDataFilter {
    public enum CommentsViewMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commentsViewModeUnspecified
        case commentsViewModeDefaultForCurrentAccess
        case commentsViewModeOmitted
        case commentsViewModeIncluded
        case other(String)
    }
}
