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

extension GoogleSheetsContracts.API.Spreadsheets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sheets: Sheets.Interface, Sendable {
        public protocol Interface {
            func copyTo(
                spreadsheetId: String,
                sheetId: Int32,
                _ query: GoogleSheetsContracts.API.Spreadsheets.Sheets.Request.CopyToQuery,
                _ request: GoogleSheetsContracts.API.Spreadsheets.Sheets.Request.CopyTo
            ) async throws(Google.Sheets.Failure) -> Google.Sheets.SheetProperties
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Sheets: HTTP.Interface {}

extension GoogleSheetsContracts.API.Spreadsheets.Sheets.CopyTo: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v4/spreadsheets"
        \.spreadsheetId
        "sheets"
        HTTP.Segment.Value<Int32>(ending: ":copyTo")
        HTTP.Query.form(GoogleSheetsContracts.API.Spreadsheets.Sheets.Request.CopyToQuery.self)
        HTTP.Body.json(GoogleSheetsContracts.API.Spreadsheets.Sheets.Request.CopyTo.self)
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Sheets {
    public enum Request {}
}

extension GoogleSheetsContracts.API.Spreadsheets.Sheets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CopyToQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Sheets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CopyTo: Hashable, Sendable, JSON.Coded {
        @Named("destinationSpreadsheetId")
        public var destinationSpreadsheetId: String?

        public init(destinationSpreadsheetId: String? = nil) {
            self.destinationSpreadsheetId = destinationSpreadsheetId
        }
    }
}
