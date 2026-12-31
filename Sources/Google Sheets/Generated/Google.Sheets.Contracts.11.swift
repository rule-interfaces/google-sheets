public import Google_Sheets_Types

extension Google.Sheets.Path.Spreadsheet {
    public struct Values: Sendable {
        package let contract: GoogleSheetsContracts.API
        package let spreadsheetId: String
    }
}

extension Google.Sheets.Path.Spreadsheet {
    public var values: Google.Sheets.Path.Spreadsheet.Values { .init(contract: contract, spreadsheetId: spreadsheetId) }
}

extension Google.Sheets.Path.Spreadsheet.Values {
    public func batchClear(fields: String? = nil, ranges: [String]? = nil) async throws(Google.Sheets.Failure) -> Google.Sheets.BatchClearValuesResponse {
        try await self.contract.spreadsheets.values.batchClear(
            spreadsheetId: self.spreadsheetId,
            GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchClearQuery(fields: fields),
            GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchClear(ranges: ranges)
        )
    }

    public func batchClearByDataFilter(
        fields: String? = nil,
        dataFilters: [Google.Sheets.DataFilter]? = nil
    ) async throws(Google.Sheets.Failure) -> Google.Sheets.BatchClearValuesByDataFilterResponse {
        try await self.contract.spreadsheets.values.batchClearByDataFilter(
            spreadsheetId: self.spreadsheetId,
            GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchClearByDataFilterQuery(fields: fields),
            GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchClearByDataFilter(dataFilters: dataFilters)
        )
    }

    public func batchGet(
        dateTimeRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetQuery.DateTimeRenderOption? = nil,
        majorDimension: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetQuery.MajorDimension? = nil,
        ranges: [String]? = nil,
        valueRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetQuery.ValueRenderOption? = nil,
        fields: String? = nil
    ) async throws(Google.Sheets.Failure) -> Google.Sheets.BatchGetValuesResponse {
        try await self.contract.spreadsheets.values.batchGet(
            spreadsheetId: self.spreadsheetId,
            GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetQuery(
                dateTimeRenderOption: dateTimeRenderOption,
                majorDimension: majorDimension,
                ranges: ranges,
                valueRenderOption: valueRenderOption,
                fields: fields
            )
        )
    }

    public func batchGetByDataFilter(
        fields: String? = nil,
        dataFilters: [Google.Sheets.DataFilter]? = nil,
        dateTimeRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetByDataFilter.DateTimeRenderOption? = nil,
        majorDimension: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetByDataFilter.MajorDimension? = nil,
        valueRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetByDataFilter.ValueRenderOption? = nil
    ) async throws(Google.Sheets.Failure) -> Google.Sheets.BatchGetValuesByDataFilterResponse {
        try await self.contract.spreadsheets.values.batchGetByDataFilter(
            spreadsheetId: self.spreadsheetId,
            GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetByDataFilterQuery(fields: fields),
            GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetByDataFilter(
                dataFilters: dataFilters,
                dateTimeRenderOption: dateTimeRenderOption,
                majorDimension: majorDimension,
                valueRenderOption: valueRenderOption
            )
        )
    }

    public func batchUpdate(
        fields: String? = nil,
        data: [Google.Sheets.ValueRange]? = nil,
        includeValuesInResponse: Bool? = nil,
        responseDateTimeRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdate.ResponseDateTimeRenderOption? = nil,
        responseValueRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdate.ResponseValueRenderOption? = nil,
        valueInputOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdate.ValueInputOption? = nil
    ) async throws(Google.Sheets.Failure) -> Google.Sheets.BatchUpdateValuesResponse {
        try await self.contract.spreadsheets.values.batchUpdate(
            spreadsheetId: self.spreadsheetId,
            GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdateQuery(fields: fields),
            GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdate(
                data: data,
                includeValuesInResponse: includeValuesInResponse,
                responseDateTimeRenderOption: responseDateTimeRenderOption,
                responseValueRenderOption: responseValueRenderOption,
                valueInputOption: valueInputOption
            )
        )
    }

    public func batchUpdateByDataFilter(
        fields: String? = nil,
        data: [Google.Sheets.DataFilterValueRange]? = nil,
        includeValuesInResponse: Bool? = nil,
        responseDateTimeRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdateByDataFilter.ResponseDateTimeRenderOption? = nil,
        responseValueRenderOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdateByDataFilter.ResponseValueRenderOption? = nil,
        valueInputOption: GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdateByDataFilter.ValueInputOption? = nil
    ) async throws(Google.Sheets.Failure) -> Google.Sheets.BatchUpdateValuesByDataFilterResponse {
        try await self.contract.spreadsheets.values.batchUpdateByDataFilter(
            spreadsheetId: self.spreadsheetId,
            GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdateByDataFilterQuery(fields: fields),
            GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdateByDataFilter(
                data: data,
                includeValuesInResponse: includeValuesInResponse,
                responseDateTimeRenderOption: responseDateTimeRenderOption,
                responseValueRenderOption: responseValueRenderOption,
                valueInputOption: valueInputOption
            )
        )
    }
}
