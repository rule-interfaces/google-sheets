public import Google_Sheets_Types

extension Google.Sheets.Path.Spreadsheet {
    public struct Metadata: Sendable {
        package let contract: GoogleSheetsContracts.API
        package let spreadsheetId: String
        package let metadataId: Int32
    }
}

extension Google.Sheets.Path.Spreadsheet {
    public func metadata(_ metadataId: Int32) -> Google.Sheets.Path.Spreadsheet.Metadata { .init(contract: contract, spreadsheetId: spreadsheetId, metadataId: metadataId) }
}

extension Google.Sheets.Path.Spreadsheet.Metadata {
    public func get(fields: String? = nil) async throws(Google.Sheets.Failure) -> Google.Sheets.DeveloperMetadata {
        try await self.contract.spreadsheets.developerMetadata.get(
            spreadsheetId: self.spreadsheetId,
            metadataId: self.metadataId,
            GoogleSheetsContracts.API.Spreadsheets.DeveloperMetadata.Request.GetQuery(fields: fields)
        )
    }
}
