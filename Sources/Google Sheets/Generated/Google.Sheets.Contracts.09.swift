public import Google_Sheets_Types

extension Google.Sheets.Path.Spreadsheet {
    public struct DeveloperMetadata: Sendable {
        package let contract: GoogleSheetsContracts.API
        package let spreadsheetId: String
    }
}

extension Google.Sheets.Path.Spreadsheet {
    public var developerMetadata: Google.Sheets.Path.Spreadsheet.DeveloperMetadata { .init(contract: contract, spreadsheetId: spreadsheetId) }
}

extension Google.Sheets.Path.Spreadsheet.DeveloperMetadata {
    public func search(fields: String? = nil, dataFilters: [Google.Sheets.DataFilter]? = nil) async throws(Google.Sheets.Failure) -> Google.Sheets.SearchDeveloperMetadataResponse {
        try await self.contract.spreadsheets.developerMetadata.search(
            spreadsheetId: self.spreadsheetId,
            GoogleSheetsContracts.API.Spreadsheets.DeveloperMetadata.Request.SearchQuery(fields: fields),
            GoogleSheetsContracts.API.Spreadsheets.DeveloperMetadata.Request.Search(dataFilters: dataFilters)
        )
    }
}
