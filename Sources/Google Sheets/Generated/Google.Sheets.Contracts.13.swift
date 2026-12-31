public import Google_Sheets_Types

extension Google.Sheets.Path.Spreadsheet {
    public struct Sheet: Sendable {
        package let contract: GoogleSheetsContracts.API
        package let spreadsheetId: String
        package let sheetId: Int32
    }
}

extension Google.Sheets.Path.Spreadsheet {
    public func sheet(_ sheetId: Int32) -> Google.Sheets.Path.Spreadsheet.Sheet { .init(contract: contract, spreadsheetId: spreadsheetId, sheetId: sheetId) }
}

extension Google.Sheets.Path.Spreadsheet.Sheet {
    public func copyTo(fields: String? = nil, destinationSpreadsheetId: String? = nil) async throws(Google.Sheets.Failure) -> Google.Sheets.SheetProperties {
        try await self.contract.spreadsheets.sheets.copyTo(
            spreadsheetId: self.spreadsheetId,
            sheetId: self.sheetId,
            GoogleSheetsContracts.API.Spreadsheets.Sheets.Request.CopyToQuery(fields: fields),
            GoogleSheetsContracts.API.Spreadsheets.Sheets.Request.CopyTo(destinationSpreadsheetId: destinationSpreadsheetId)
        )
    }
}
