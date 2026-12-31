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
    public struct Values: Values.Interface, Sendable {
        public protocol Interface {
            func append(
                spreadsheetId: String,
                range: String,
                _ query: GoogleSheetsContracts.API.Spreadsheets.Values.Request.AppendQuery,
                _ request: GoogleSheetsContracts.API.Spreadsheets.Values.Request.Append
            ) async throws(Google.Sheets.Failure) -> Google.Sheets.AppendValuesResponse
            func clear(
                spreadsheetId: String,
                range: String,
                _ query: GoogleSheetsContracts.API.Spreadsheets.Values.Request.ClearQuery,
                _ request: JSON
            ) async throws(Google.Sheets.Failure) -> Google.Sheets.ClearValuesResponse
            func batchClear(
                spreadsheetId: String,
                _ query: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchClearQuery,
                _ request: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchClear
            ) async throws(Google.Sheets.Failure) -> Google.Sheets.BatchClearValuesResponse
            func batchClearByDataFilter(
                spreadsheetId: String,
                _ query: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchClearByDataFilterQuery,
                _ request: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchClearByDataFilter
            ) async throws(Google.Sheets.Failure) -> Google.Sheets.BatchClearValuesByDataFilterResponse
            func batchGet(
                spreadsheetId: String,
                _ query: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetQuery
            ) async throws(Google.Sheets.Failure) -> Google.Sheets.BatchGetValuesResponse
            func batchGetByDataFilter(
                spreadsheetId: String,
                _ query: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetByDataFilterQuery,
                _ request: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetByDataFilter
            ) async throws(Google.Sheets.Failure) -> Google.Sheets.BatchGetValuesByDataFilterResponse
            func batchUpdate(
                spreadsheetId: String,
                _ query: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdateQuery,
                _ request: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdate
            ) async throws(Google.Sheets.Failure) -> Google.Sheets.BatchUpdateValuesResponse
            func batchUpdateByDataFilter(
                spreadsheetId: String,
                _ query: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdateByDataFilterQuery,
                _ request: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdateByDataFilter
            ) async throws(Google.Sheets.Failure) -> Google.Sheets.BatchUpdateValuesByDataFilterResponse
            func get(spreadsheetId: String, range: String, _ query: GoogleSheetsContracts.API.Spreadsheets.Values.Request.GetQuery) async throws(Google.Sheets.Failure) -> Google.Sheets.ValueRange
            func replace(
                spreadsheetId: String,
                range: String,
                _ query: GoogleSheetsContracts.API.Spreadsheets.Values.Request.ReplaceQuery,
                _ request: GoogleSheetsContracts.API.Spreadsheets.Values.Request.Replace
            ) async throws(Google.Sheets.Failure) -> Google.Sheets.UpdateValuesResponse
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values: HTTP.Interface {}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Append: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v4/spreadsheets"
        \.spreadsheetId
        "values"
        HTTP.Segment.Value<String>(ending: ":append")
        HTTP.Query.form(GoogleSheetsContracts.API.Spreadsheets.Values.Request.AppendQuery.self)
        HTTP.Body.json(GoogleSheetsContracts.API.Spreadsheets.Values.Request.Append.self)
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.BatchClear: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v4/spreadsheets"
        \.spreadsheetId
        "values:batchClear"
        HTTP.Query.form(GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchClearQuery.self)
        HTTP.Body.json(GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchClear.self)
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.BatchClearByDataFilter: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v4/spreadsheets"
        \.spreadsheetId
        "values:batchClearByDataFilter"
        HTTP.Query.form(GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchClearByDataFilterQuery.self)
        HTTP.Body.json(GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchClearByDataFilter.self)
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.BatchGet: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v4/spreadsheets"
        \.spreadsheetId
        "values:batchGet"
        HTTP.Query.form(GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetQuery.self)
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.BatchGetByDataFilter: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v4/spreadsheets"
        \.spreadsheetId
        "values:batchGetByDataFilter"
        HTTP.Query.form(GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetByDataFilterQuery.self)
        HTTP.Body.json(GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetByDataFilter.self)
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.BatchUpdate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v4/spreadsheets"
        \.spreadsheetId
        "values:batchUpdate"
        HTTP.Query.form(GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdateQuery.self)
        HTTP.Body.json(GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdate.self)
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.BatchUpdateByDataFilter: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v4/spreadsheets"
        \.spreadsheetId
        "values:batchUpdateByDataFilter"
        HTTP.Query.form(GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdateByDataFilterQuery.self)
        HTTP.Body.json(GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdateByDataFilter.self)
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Clear: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v4/spreadsheets"
        \.spreadsheetId
        "values"
        HTTP.Segment.Value<String>(ending: ":clear")
        HTTP.Query.form(GoogleSheetsContracts.API.Spreadsheets.Values.Request.ClearQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v4/spreadsheets"
        \.spreadsheetId
        "values"
        \.range
        HTTP.Query.form(GoogleSheetsContracts.API.Spreadsheets.Values.Request.GetQuery.self)
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v4/spreadsheets"
        \.spreadsheetId
        "values"
        \.range
        HTTP.Query.form(GoogleSheetsContracts.API.Spreadsheets.Values.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleSheetsContracts.API.Spreadsheets.Values.Request.Replace.self)
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values {
    public enum Request {}
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AppendQuery: Hashable, Sendable, Form.Coded {
        @Named("includeValuesInResponse")
        public var includeValuesInResponse: Bool?
        @Named("insertDataOption")
        public var insertDataOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.AppendQuery.InsertDataOption?
        @Named("responseDateTimeRenderOption")
        public var responseDateTimeRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.AppendQuery.ResponseDateTimeRenderOption?
        @Named("responseValueRenderOption")
        public var responseValueRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.AppendQuery.ResponseValueRenderOption?
        @Named("valueInputOption")
        public var valueInputOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.AppendQuery.ValueInputOption?
        public var fields: String?

        public init(
            includeValuesInResponse: Bool? = nil,
            insertDataOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.AppendQuery.InsertDataOption? = nil,
            responseDateTimeRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.AppendQuery.ResponseDateTimeRenderOption? = nil,
            responseValueRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.AppendQuery.ResponseValueRenderOption? = nil,
            valueInputOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.AppendQuery.ValueInputOption? = nil,
            fields: String? = nil
        ) {
            self.includeValuesInResponse = includeValuesInResponse
            self.insertDataOption = insertDataOption
            self.responseDateTimeRenderOption = responseDateTimeRenderOption
            self.responseValueRenderOption = responseValueRenderOption
            self.valueInputOption = valueInputOption
            self.fields = fields
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Append: Hashable, Sendable, JSON.Coded {
        @Named("majorDimension")
        public var majorDimension: GoogleSheetsContracts.API.Spreadsheets.Values.Request.Append.MajorDimension?
        public var range: String?
        public var values: [[JSON]]?

        public init(majorDimension: GoogleSheetsContracts.API.Spreadsheets.Values.Request.Append.MajorDimension? = nil, range: String? = nil, values: [[JSON]]? = nil) {
            self.majorDimension = majorDimension
            self.range = range
            self.values = values
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct BatchClearQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchClear: Hashable, Sendable, JSON.Coded {
        public var ranges: [String]?

        public init(ranges: [String]? = nil) {
            self.ranges = ranges
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct BatchClearByDataFilterQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchClearByDataFilter: Hashable, Sendable, JSON.Coded {
        @Named("dataFilters")
        public var dataFilters: [Google.Sheets.DataFilter]?

        public init(dataFilters: [Google.Sheets.DataFilter]? = nil) {
            self.dataFilters = dataFilters
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct BatchGetQuery: Hashable, Sendable, Form.Coded {
        @Named("dateTimeRenderOption")
        public var dateTimeRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetQuery.DateTimeRenderOption?
        @Named("majorDimension")
        public var majorDimension: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetQuery.MajorDimension?
        public var ranges: [String]?
        @Named("valueRenderOption")
        public var valueRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetQuery.ValueRenderOption?
        public var fields: String?

        public init(
            dateTimeRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetQuery.DateTimeRenderOption? = nil,
            majorDimension: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetQuery.MajorDimension? = nil,
            ranges: [String]? = nil,
            valueRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetQuery.ValueRenderOption? = nil,
            fields: String? = nil
        ) {
            self.dateTimeRenderOption = dateTimeRenderOption
            self.majorDimension = majorDimension
            self.ranges = ranges
            self.valueRenderOption = valueRenderOption
            self.fields = fields
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct BatchGetByDataFilterQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchGetByDataFilter: Hashable, Sendable, JSON.Coded {
        @Named("dataFilters")
        public var dataFilters: [Google.Sheets.DataFilter]?
        @Named("dateTimeRenderOption")
        public var dateTimeRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetByDataFilter.DateTimeRenderOption?
        @Named("majorDimension")
        public var majorDimension: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetByDataFilter.MajorDimension?
        @Named("valueRenderOption")
        public var valueRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetByDataFilter.ValueRenderOption?

        public init(
            dataFilters: [Google.Sheets.DataFilter]? = nil,
            dateTimeRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetByDataFilter.DateTimeRenderOption? = nil,
            majorDimension: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetByDataFilter.MajorDimension? = nil,
            valueRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetByDataFilter.ValueRenderOption? = nil
        ) {
            self.dataFilters = dataFilters
            self.dateTimeRenderOption = dateTimeRenderOption
            self.majorDimension = majorDimension
            self.valueRenderOption = valueRenderOption
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct BatchUpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchUpdate: Hashable, Sendable, JSON.Coded {
        public var data: [Google.Sheets.ValueRange]?
        @Named("includeValuesInResponse")
        public var includeValuesInResponse: Bool?
        @Named("responseDateTimeRenderOption")
        public var responseDateTimeRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdate.ResponseDateTimeRenderOption?
        @Named("responseValueRenderOption")
        public var responseValueRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdate.ResponseValueRenderOption?
        @Named("valueInputOption")
        public var valueInputOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdate.ValueInputOption?

        public init(
            data: [Google.Sheets.ValueRange]? = nil,
            includeValuesInResponse: Bool? = nil,
            responseDateTimeRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdate.ResponseDateTimeRenderOption? = nil,
            responseValueRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdate.ResponseValueRenderOption? = nil,
            valueInputOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdate.ValueInputOption? = nil
        ) {
            self.data = data
            self.includeValuesInResponse = includeValuesInResponse
            self.responseDateTimeRenderOption = responseDateTimeRenderOption
            self.responseValueRenderOption = responseValueRenderOption
            self.valueInputOption = valueInputOption
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct BatchUpdateByDataFilterQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchUpdateByDataFilter: Hashable, Sendable, JSON.Coded {
        public var data: [Google.Sheets.DataFilterValueRange]?
        @Named("includeValuesInResponse")
        public var includeValuesInResponse: Bool?
        @Named("responseDateTimeRenderOption")
        public var responseDateTimeRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdateByDataFilter.ResponseDateTimeRenderOption?
        @Named("responseValueRenderOption")
        public var responseValueRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdateByDataFilter.ResponseValueRenderOption?
        @Named("valueInputOption")
        public var valueInputOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdateByDataFilter.ValueInputOption?

        public init(
            data: [Google.Sheets.DataFilterValueRange]? = nil,
            includeValuesInResponse: Bool? = nil,
            responseDateTimeRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdateByDataFilter.ResponseDateTimeRenderOption? = nil,
            responseValueRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdateByDataFilter.ResponseValueRenderOption? = nil,
            valueInputOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdateByDataFilter.ValueInputOption? = nil
        ) {
            self.data = data
            self.includeValuesInResponse = includeValuesInResponse
            self.responseDateTimeRenderOption = responseDateTimeRenderOption
            self.responseValueRenderOption = responseValueRenderOption
            self.valueInputOption = valueInputOption
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ClearQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("dateTimeRenderOption")
        public var dateTimeRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.GetQuery.DateTimeRenderOption?
        @Named("majorDimension")
        public var majorDimension: GoogleSheetsContracts.API.Spreadsheets.Values.Request.GetQuery.MajorDimension?
        @Named("valueRenderOption")
        public var valueRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.GetQuery.ValueRenderOption?
        public var fields: String?

        public init(
            dateTimeRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.GetQuery.DateTimeRenderOption? = nil,
            majorDimension: GoogleSheetsContracts.API.Spreadsheets.Values.Request.GetQuery.MajorDimension? = nil,
            valueRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.GetQuery.ValueRenderOption? = nil,
            fields: String? = nil
        ) {
            self.dateTimeRenderOption = dateTimeRenderOption
            self.majorDimension = majorDimension
            self.valueRenderOption = valueRenderOption
            self.fields = fields
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("includeValuesInResponse")
        public var includeValuesInResponse: Bool?
        @Named("responseDateTimeRenderOption")
        public var responseDateTimeRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.ReplaceQuery.ResponseDateTimeRenderOption?
        @Named("responseValueRenderOption")
        public var responseValueRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.ReplaceQuery.ResponseValueRenderOption?
        @Named("valueInputOption")
        public var valueInputOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.ReplaceQuery.ValueInputOption?
        public var fields: String?

        public init(
            includeValuesInResponse: Bool? = nil,
            responseDateTimeRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.ReplaceQuery.ResponseDateTimeRenderOption? = nil,
            responseValueRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.ReplaceQuery.ResponseValueRenderOption? = nil,
            valueInputOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.ReplaceQuery.ValueInputOption? = nil,
            fields: String? = nil
        ) {
            self.includeValuesInResponse = includeValuesInResponse
            self.responseDateTimeRenderOption = responseDateTimeRenderOption
            self.responseValueRenderOption = responseValueRenderOption
            self.valueInputOption = valueInputOption
            self.fields = fields
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("majorDimension")
        public var majorDimension: GoogleSheetsContracts.API.Spreadsheets.Values.Request.Replace.MajorDimension?
        public var range: String?
        public var values: [[JSON]]?

        public init(majorDimension: GoogleSheetsContracts.API.Spreadsheets.Values.Request.Replace.MajorDimension? = nil, range: String? = nil, values: [[JSON]]? = nil) {
            self.majorDimension = majorDimension
            self.range = range
            self.values = values
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.AppendQuery.InsertDataOption {
    public var description: String { rawValue }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.AppendQuery.ResponseDateTimeRenderOption {
    public var description: String { rawValue }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.AppendQuery.ResponseValueRenderOption {
    public var description: String { rawValue }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.AppendQuery.ValueInputOption {
    public var description: String { rawValue }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.AppendQuery {
    public enum InsertDataOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case overwrite = "OVERWRITE"
        case insertRows = "INSERT_ROWS"
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.AppendQuery {
    public enum ResponseDateTimeRenderOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case serialNumber = "SERIAL_NUMBER"
        case formattedString = "FORMATTED_STRING"
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.AppendQuery {
    public enum ResponseValueRenderOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case formattedValue = "FORMATTED_VALUE"
        case unformattedValue = "UNFORMATTED_VALUE"
        case formula = "FORMULA"
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.AppendQuery {
    public enum ValueInputOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inputValueOptionUnspecified = "INPUT_VALUE_OPTION_UNSPECIFIED"
        case raw = "RAW"
        case userEntered = "USER_ENTERED"
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.Append.MajorDimension {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DIMENSION_UNSPECIFIED": .dimensionUnspecified
            case "ROWS": .rows
            case "COLUMNS": .columns
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dimensionUnspecified: "DIMENSION_UNSPECIFIED"
        case .rows: "ROWS"
        case .columns: "COLUMNS"
        case .other(let value): value
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.Append {
    public enum MajorDimension: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dimensionUnspecified
        case rows
        case columns
        case other(String)
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetQuery.DateTimeRenderOption {
    public var description: String { rawValue }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetQuery.MajorDimension {
    public var description: String { rawValue }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetQuery.ValueRenderOption {
    public var description: String { rawValue }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetQuery {
    public enum DateTimeRenderOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case serialNumber = "SERIAL_NUMBER"
        case formattedString = "FORMATTED_STRING"
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetQuery {
    public enum MajorDimension: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case dimensionUnspecified = "DIMENSION_UNSPECIFIED"
        case rows = "ROWS"
        case columns = "COLUMNS"
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetQuery {
    public enum ValueRenderOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case formattedValue = "FORMATTED_VALUE"
        case unformattedValue = "UNFORMATTED_VALUE"
        case formula = "FORMULA"
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetByDataFilter.DateTimeRenderOption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SERIAL_NUMBER": .serialNumber
            case "FORMATTED_STRING": .formattedString
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .serialNumber: "SERIAL_NUMBER"
        case .formattedString: "FORMATTED_STRING"
        case .other(let value): value
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetByDataFilter.MajorDimension {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DIMENSION_UNSPECIFIED": .dimensionUnspecified
            case "ROWS": .rows
            case "COLUMNS": .columns
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dimensionUnspecified: "DIMENSION_UNSPECIFIED"
        case .rows: "ROWS"
        case .columns: "COLUMNS"
        case .other(let value): value
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetByDataFilter.ValueRenderOption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FORMATTED_VALUE": .formattedValue
            case "UNFORMATTED_VALUE": .unformattedValue
            case "FORMULA": .formula
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .formattedValue: "FORMATTED_VALUE"
        case .unformattedValue: "UNFORMATTED_VALUE"
        case .formula: "FORMULA"
        case .other(let value): value
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetByDataFilter {
    public enum DateTimeRenderOption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case serialNumber
        case formattedString
        case other(String)
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetByDataFilter {
    public enum MajorDimension: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dimensionUnspecified
        case rows
        case columns
        case other(String)
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetByDataFilter {
    public enum ValueRenderOption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case formattedValue
        case unformattedValue
        case formula
        case other(String)
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdate.ResponseDateTimeRenderOption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SERIAL_NUMBER": .serialNumber
            case "FORMATTED_STRING": .formattedString
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .serialNumber: "SERIAL_NUMBER"
        case .formattedString: "FORMATTED_STRING"
        case .other(let value): value
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdate.ResponseValueRenderOption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FORMATTED_VALUE": .formattedValue
            case "UNFORMATTED_VALUE": .unformattedValue
            case "FORMULA": .formula
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .formattedValue: "FORMATTED_VALUE"
        case .unformattedValue: "UNFORMATTED_VALUE"
        case .formula: "FORMULA"
        case .other(let value): value
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdate.ValueInputOption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INPUT_VALUE_OPTION_UNSPECIFIED": .inputValueOptionUnspecified
            case "RAW": .raw
            case "USER_ENTERED": .userEntered
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inputValueOptionUnspecified: "INPUT_VALUE_OPTION_UNSPECIFIED"
        case .raw: "RAW"
        case .userEntered: "USER_ENTERED"
        case .other(let value): value
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdate {
    public enum ResponseDateTimeRenderOption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case serialNumber
        case formattedString
        case other(String)
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdate {
    public enum ResponseValueRenderOption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case formattedValue
        case unformattedValue
        case formula
        case other(String)
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdate {
    public enum ValueInputOption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inputValueOptionUnspecified
        case raw
        case userEntered
        case other(String)
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdateByDataFilter.ResponseDateTimeRenderOption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SERIAL_NUMBER": .serialNumber
            case "FORMATTED_STRING": .formattedString
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .serialNumber: "SERIAL_NUMBER"
        case .formattedString: "FORMATTED_STRING"
        case .other(let value): value
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdateByDataFilter.ResponseValueRenderOption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FORMATTED_VALUE": .formattedValue
            case "UNFORMATTED_VALUE": .unformattedValue
            case "FORMULA": .formula
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .formattedValue: "FORMATTED_VALUE"
        case .unformattedValue: "UNFORMATTED_VALUE"
        case .formula: "FORMULA"
        case .other(let value): value
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdateByDataFilter.ValueInputOption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INPUT_VALUE_OPTION_UNSPECIFIED": .inputValueOptionUnspecified
            case "RAW": .raw
            case "USER_ENTERED": .userEntered
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inputValueOptionUnspecified: "INPUT_VALUE_OPTION_UNSPECIFIED"
        case .raw: "RAW"
        case .userEntered: "USER_ENTERED"
        case .other(let value): value
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdateByDataFilter {
    public enum ResponseDateTimeRenderOption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case serialNumber
        case formattedString
        case other(String)
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdateByDataFilter {
    public enum ResponseValueRenderOption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case formattedValue
        case unformattedValue
        case formula
        case other(String)
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdateByDataFilter {
    public enum ValueInputOption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inputValueOptionUnspecified
        case raw
        case userEntered
        case other(String)
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.GetQuery.DateTimeRenderOption {
    public var description: String { rawValue }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.GetQuery.MajorDimension {
    public var description: String { rawValue }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.GetQuery.ValueRenderOption {
    public var description: String { rawValue }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.GetQuery {
    public enum DateTimeRenderOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case serialNumber = "SERIAL_NUMBER"
        case formattedString = "FORMATTED_STRING"
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.GetQuery {
    public enum MajorDimension: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case dimensionUnspecified = "DIMENSION_UNSPECIFIED"
        case rows = "ROWS"
        case columns = "COLUMNS"
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.GetQuery {
    public enum ValueRenderOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case formattedValue = "FORMATTED_VALUE"
        case unformattedValue = "UNFORMATTED_VALUE"
        case formula = "FORMULA"
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.ReplaceQuery.ResponseDateTimeRenderOption {
    public var description: String { rawValue }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.ReplaceQuery.ResponseValueRenderOption {
    public var description: String { rawValue }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.ReplaceQuery.ValueInputOption {
    public var description: String { rawValue }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.ReplaceQuery {
    public enum ResponseDateTimeRenderOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case serialNumber = "SERIAL_NUMBER"
        case formattedString = "FORMATTED_STRING"
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.ReplaceQuery {
    public enum ResponseValueRenderOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case formattedValue = "FORMATTED_VALUE"
        case unformattedValue = "UNFORMATTED_VALUE"
        case formula = "FORMULA"
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.ReplaceQuery {
    public enum ValueInputOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inputValueOptionUnspecified = "INPUT_VALUE_OPTION_UNSPECIFIED"
        case raw = "RAW"
        case userEntered = "USER_ENTERED"
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.Replace.MajorDimension {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DIMENSION_UNSPECIFIED": .dimensionUnspecified
            case "ROWS": .rows
            case "COLUMNS": .columns
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dimensionUnspecified: "DIMENSION_UNSPECIFIED"
        case .rows: "ROWS"
        case .columns: "COLUMNS"
        case .other(let value): value
        }
    }
}

extension GoogleSheetsContracts.API.Spreadsheets.Values.Request.Replace {
    public enum MajorDimension: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dimensionUnspecified
        case rows
        case columns
        case other(String)
    }
}
