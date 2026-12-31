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
        includeValuesInResponse: Bool? = nil,
        insertDataOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.AppendQuery.InsertDataOption? = nil,
        responseDateTimeRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.AppendQuery.ResponseDateTimeRenderOption? = nil,
        responseValueRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.AppendQuery.ResponseValueRenderOption? = nil,
        valueInputOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.AppendQuery.ValueInputOption? = nil,
        fields: String? = nil,
        majorDimension: GoogleSheetsContracts.API.Spreadsheets.Values.Request.Append.MajorDimension? = nil,
        range: String? = nil,
        values: [[JSON]]? = nil
    ) async throws(Google.Sheets.Failure) -> Google.Sheets.AppendValuesResponse {
        try await self.contract.spreadsheets.values.append(
            spreadsheetId: self.spreadsheetId,
            range: self.range,
            GoogleSheetsContracts.API.Spreadsheets.Values.Request.AppendQuery(
                includeValuesInResponse: includeValuesInResponse,
                insertDataOption: insertDataOption,
                responseDateTimeRenderOption: responseDateTimeRenderOption,
                responseValueRenderOption: responseValueRenderOption,
                valueInputOption: valueInputOption,
                fields: fields
            ),
            GoogleSheetsContracts.API.Spreadsheets.Values.Request.Append(majorDimension: majorDimension, range: range, values: values)
        )
    }

    public func clear(_ query: GoogleSheetsContracts.API.Spreadsheets.Values.Request.ClearQuery, _ request: JSON) async throws(Google.Sheets.Failure) -> Google.Sheets.ClearValuesResponse {
        try await self.contract.spreadsheets.values.clear(spreadsheetId: self.spreadsheetId, range: self.range, query, request)
    }

    public func get(
        dateTimeRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.GetQuery.DateTimeRenderOption? = nil,
        majorDimension: GoogleSheetsContracts.API.Spreadsheets.Values.Request.GetQuery.MajorDimension? = nil,
        valueRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.GetQuery.ValueRenderOption? = nil,
        fields: String? = nil
    ) async throws(Google.Sheets.Failure) -> Google.Sheets.ValueRange {
        try await self.contract.spreadsheets.values.get(
            spreadsheetId: self.spreadsheetId,
            range: self.range,
            GoogleSheetsContracts.API.Spreadsheets.Values.Request.GetQuery(
                dateTimeRenderOption: dateTimeRenderOption,
                majorDimension: majorDimension,
                valueRenderOption: valueRenderOption,
                fields: fields
            )
        )
    }

    public func replace(
        includeValuesInResponse: Bool? = nil,
        responseDateTimeRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.ReplaceQuery.ResponseDateTimeRenderOption? = nil,
        responseValueRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.ReplaceQuery.ResponseValueRenderOption? = nil,
        valueInputOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.ReplaceQuery.ValueInputOption? = nil,
        fields: String? = nil,
        majorDimension: GoogleSheetsContracts.API.Spreadsheets.Values.Request.Replace.MajorDimension? = nil,
        range: String? = nil,
        values: [[JSON]]? = nil
    ) async throws(Google.Sheets.Failure) -> Google.Sheets.UpdateValuesResponse {
        try await self.contract.spreadsheets.values.replace(
            spreadsheetId: self.spreadsheetId,
            range: self.range,
            GoogleSheetsContracts.API.Spreadsheets.Values.Request.ReplaceQuery(
                includeValuesInResponse: includeValuesInResponse,
                responseDateTimeRenderOption: responseDateTimeRenderOption,
                responseValueRenderOption: responseValueRenderOption,
                valueInputOption: valueInputOption,
                fields: fields
            ),
            GoogleSheetsContracts.API.Spreadsheets.Values.Request.Replace(majorDimension: majorDimension, range: range, values: values)
        )
    }
}
