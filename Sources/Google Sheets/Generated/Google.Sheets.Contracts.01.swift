import Coder_Macros
public import Form
public import Form_Macros
public import Google_Sheets_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleSheetsContracts.API.Spreadsheets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeveloperMetadata: DeveloperMetadata.Interface, Sendable {
        public protocol Interface {
            func get(
                spreadsheetId: String,
                metadataId: Int32,
                _ query: GoogleSheetsContracts.API.Spreadsheets.DeveloperMetadata.Request.GetQuery
            ) async throws(Google.Sheets.Failure) -> Google.Sheets.DeveloperMetadata
            func search(
                spreadsheetId: String,
                _ query: GoogleSheetsContracts.API.Spreadsheets.DeveloperMetadata.Request.SearchQuery,
                _ request: GoogleSheetsContracts.API.Spreadsheets.DeveloperMetadata.Request.Search
            ) async throws(Google.Sheets.Failure) -> Google.Sheets.SearchDeveloperMetadataResponse
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.DeveloperMetadata: HTTP.Interface {}

extension GoogleSheetsContracts.API.Spreadsheets.DeveloperMetadata.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v4/spreadsheets"
        \.spreadsheetId
        "developerMetadata"
        \.metadataId
        HTTP.Query.form(GoogleSheetsContracts.API.Spreadsheets.DeveloperMetadata.Request.GetQuery.self)
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.DeveloperMetadata.Search: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v4/spreadsheets"
        \.spreadsheetId
        "developerMetadata:search"
        HTTP.Query.form(GoogleSheetsContracts.API.Spreadsheets.DeveloperMetadata.Request.SearchQuery.self)
        HTTP.Body.json(GoogleSheetsContracts.API.Spreadsheets.DeveloperMetadata.Request.Search.self)
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.DeveloperMetadata {
    public enum Request {}
}

extension GoogleSheetsContracts.API.Spreadsheets.DeveloperMetadata.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.DeveloperMetadata.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SearchQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.DeveloperMetadata.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Search: Hashable, Sendable, JSON.Coded {
        @Named("dataFilters")
        public var dataFilters: [Google.Sheets.DataFilter]?

        public init(dataFilters: [Google.Sheets.DataFilter]? = nil) {
            self.dataFilters = dataFilters
        }
    }
}
