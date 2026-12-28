public import Google_Sheets_Types
public import JSON

extension Google.Sheets.Path.Spreadsheet {
    public struct Range: Sendable {
        package let contract: GoogleSheetsContracts.API
        package let spreadsheetId: String
        package let range: String
    }
}

extension Google.Sheets.Path.Spreadsheet {
    public func range(_ range: String) -> Google.Sheets.Path.Spreadsheet.Range { .init(contract: contract, spreadsheetId: spreadsheetId, range: range) }
}

extension Google.Sheets.Path.Spreadsheet.Range {
    public func append(
        _ query: GoogleSheetsContracts.API.Spreadsheets.Values.Request.AppendQuery,
        _ request: GoogleSheetsContracts.API.Spreadsheets.Values.Request.Append
    ) async throws(Google.Sheets.Failure) -> Google.Sheets.AppendValuesResponse {
        try await self.contract.spreadsheets.values.append(spreadsheetId: self.spreadsheetId, range: self.range, query, request)
    }

    public func clear(_ request: JSON) async throws(Google.Sheets.Failure) -> Google.Sheets.ClearValuesResponse {
        try await self.contract.spreadsheets.values.clear(spreadsheetId: self.spreadsheetId, range: self.range, request)
    }

    public func get(
        dateTimeRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.GetQuery.DateTimeRenderOption? = nil,
        majorDimension: GoogleSheetsContracts.API.Spreadsheets.Values.Request.GetQuery.MajorDimension? = nil,
        valueRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.GetQuery.ValueRenderOption? = nil
    ) async throws(Google.Sheets.Failure) -> Google.Sheets.ValueRange {
        try await self.contract.spreadsheets.values.get(
            spreadsheetId: self.spreadsheetId,
            range: self.range,
            GoogleSheetsContracts.API.Spreadsheets.Values.Request.GetQuery(dateTimeRenderOption: dateTimeRenderOption, majorDimension: majorDimension, valueRenderOption: valueRenderOption)
        )
    }

    public func replace(
        _ query: GoogleSheetsContracts.API.Spreadsheets.Values.Request.ReplaceQuery,
        _ request: GoogleSheetsContracts.API.Spreadsheets.Values.Request.Replace
    ) async throws(Google.Sheets.Failure) -> Google.Sheets.UpdateValuesResponse {
        try await self.contract.spreadsheets.values.replace(spreadsheetId: self.spreadsheetId, range: self.range, query, request)
    }
}
