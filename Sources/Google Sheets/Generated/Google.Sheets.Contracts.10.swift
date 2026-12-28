public import Google_Sheets_Types

extension Google.Sheets.Path.Spreadsheet {
    public struct Sheets: Sendable {
        package let contract: GoogleSheetsContracts.API
        package let spreadsheetId: String
    }
}

extension Google.Sheets.Path.Spreadsheet {
    public var sheets: Google.Sheets.Path.Spreadsheet.Sheets { .init(contract: contract, spreadsheetId: spreadsheetId) }
}
