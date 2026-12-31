public import Google_Sheets_Types

extension Google.Sheets.Path {
    public struct Spreadsheet: Sendable {
        package let contract: GoogleSheetsContracts.API
        package let spreadsheetId: String
    }
}

extension Google.Sheets.Path {
    public func spreadsheet(_ spreadsheetId: String) -> Google.Sheets.Path.Spreadsheet { .init(contract: contract, spreadsheetId: spreadsheetId) }
}

extension Google.Sheets.Path.Spreadsheet {
    public func batchUpdate(
        fields: String? = nil,
        commentsViewMode: GoogleSheetsContracts.API.Spreadsheets.Request.BatchUpdate.CommentsViewMode? = nil,
        includeSpreadsheetInResponse: Bool? = nil,
        requests: [Google.Sheets.Request]? = nil,
        responseIncludeGridData: Bool? = nil,
        responseRanges: [String]? = nil
    ) async throws(Google.Sheets.Failure) -> Google.Sheets.BatchUpdateSpreadsheetResponse {
        try await self.contract.spreadsheets.batchUpdate(
            spreadsheetId: self.spreadsheetId,
            GoogleSheetsContracts.API.Spreadsheets.Request.BatchUpdateQuery(fields: fields),
            GoogleSheetsContracts.API.Spreadsheets.Request.BatchUpdate(
                commentsViewMode: commentsViewMode,
                includeSpreadsheetInResponse: includeSpreadsheetInResponse,
                requests: requests,
                responseIncludeGridData: responseIncludeGridData,
                responseRanges: responseRanges
            )
        )
    }

    public func get(
        commentsViewMode: GoogleSheetsContracts.API.Spreadsheets.Request.GetQuery.CommentsViewMode? = nil,
        excludeTablesInBandedRanges: Bool? = nil,
        includeGridData: Bool? = nil,
        ranges: [String]? = nil,
        fields: String? = nil
    ) async throws(Google.Sheets.Failure) -> Google.Sheets.Spreadsheet {
        try await self.contract.spreadsheets.get(
            spreadsheetId: self.spreadsheetId,
            GoogleSheetsContracts.API.Spreadsheets.Request.GetQuery(
                commentsViewMode: commentsViewMode,
                excludeTablesInBandedRanges: excludeTablesInBandedRanges,
                includeGridData: includeGridData,
                ranges: ranges,
                fields: fields
            )
        )
    }

    public func getByDataFilter(
        fields: String? = nil,
        commentsViewMode: GoogleSheetsContracts.API.Spreadsheets.Request.GetByDataFilter.CommentsViewMode? = nil,
        dataFilters: [Google.Sheets.DataFilter]? = nil,
        excludeTablesInBandedRanges: Bool? = nil,
        includeGridData: Bool? = nil
    ) async throws(Google.Sheets.Failure) -> Google.Sheets.Spreadsheet {
        try await self.contract.spreadsheets.getByDataFilter(
            spreadsheetId: self.spreadsheetId,
            GoogleSheetsContracts.API.Spreadsheets.Request.GetByDataFilterQuery(fields: fields),
            GoogleSheetsContracts.API.Spreadsheets.Request.GetByDataFilter(
                commentsViewMode: commentsViewMode,
                dataFilters: dataFilters,
                excludeTablesInBandedRanges: excludeTablesInBandedRanges,
                includeGridData: includeGridData
            )
        )
    }
}
